import { MockedProvider } from "@apollo/client/testing";
import { fireEvent, render, screen } from "@testing-library/react";
import {
  GET_DEPTS,
  GET_EMPLOYEES,
  PAGINATE_DEPARTMENTS,
  PAGINATE_FIRST_EMPLOYEE,
} from "../queries";
import Auth from "./Auth";
import MainPage from "./MainPage";
import Pagination from "./Pagination";

jest.mock("jwt-decode", () => () => ({ exp: Date.now() / 1000 + 60 }));

afterEach(() => localStorage.removeItem("token"));

test("the account icon switches the login form to registration", () => {
  render(
    <MockedProvider>
      <Auth />
    </MockedProvider>
  );

  expect(
    screen.getByRole("button", { name: "Login with JWT" })
  ).toBeInTheDocument();
  fireEvent.click(screen.getByTestId("FlipCameraAndroidIcon"));
  expect(
    screen.getByRole("button", { name: "Create new user" })
  ).toBeInTheDocument();
});

test("the directory renders one request error when the other request succeeds", async () => {
  localStorage.setItem("token", "test-token");

  render(
    <MockedProvider
      mocks={[
        {
          request: { query: GET_DEPTS },
          error: new Error("Departments unavailable"),
        },
        {
          request: { query: GET_EMPLOYEES },
          result: {
            data: {
              allEmployees: { __typename: "EmployeeTypeConnection", edges: [] },
            },
          },
        },
      ]}
    >
      <MainPage />
    </MockedProvider>
  );

  expect(
    await screen.findByRole("heading", {
      name: "Department data fetch error: Departments unavailable",
    })
  ).toBeInTheDocument();
});

test("pagination passes an integer to GraphQL and displays results", async () => {
  render(
    <MockedProvider
      mocks={[
        {
          request: {
            query: PAGINATE_DEPARTMENTS,
            variables: { first: 3, after: null },
          },
          result: {
            data: {
              allDepartments: {
                __typename: "DepartmentTypeConnection",
                edges: [],
                pageInfo: {
                  __typename: "PageInfo",
                  startCursor: null,
                  endCursor: null,
                  hasNextPage: false,
                },
              },
            },
          },
        },
        {
          request: {
            query: PAGINATE_FIRST_EMPLOYEE,
            variables: { first: 2 },
          },
          result: {
            data: {
              allEmployees: {
                __typename: "EmployeeTypeConnection",
                edges: [
                  {
                    __typename: "EmployeeTypeEdge",
                    node: {
                      __typename: "EmployeeType",
                      id: "employee-1",
                      name: "Aki",
                      joinYear: 2020,
                      department: {
                        __typename: "DepartmentType",
                        id: "dept-1",
                        deptName: "Design",
                      },
                    },
                  },
                ],
              },
            },
          },
        },
      ]}
    >
      <Pagination />
    </MockedProvider>
  );

  await screen.findByRole("heading", { name: "Paginate by first" });
  fireEvent.change(screen.getAllByRole("spinbutton")[0], {
    target: { value: "2" },
  });
  fireEvent.click(screen.getAllByTestId("SearchIcon")[0]);

  expect(await screen.findByText("Aki / 2020 / Design")).toBeInTheDocument();
});

test("loading another department page keeps the first page visible", async () => {
  const departmentPage = (after, id, deptName, hasNextPage) => ({
    request: {
      query: PAGINATE_DEPARTMENTS,
      variables: { first: 3, after },
    },
    result: {
      data: {
        allDepartments: {
          __typename: "DepartmentTypeConnection",
          edges: [
            {
              __typename: "DepartmentTypeEdge",
              cursor: id,
              node: { __typename: "DepartmentType", id, deptName },
            },
          ],
          pageInfo: {
            __typename: "PageInfo",
            startCursor: id,
            endCursor: id,
            hasNextPage,
          },
        },
      },
    },
  });

  render(
    <MockedProvider
      mocks={[
        departmentPage(null, "design", "Design", true),
        departmentPage("design", "engineering", "Engineering", false),
      ]}
    >
      <Pagination />
    </MockedProvider>
  );

  fireEvent.click(await screen.findByRole("button", { name: "Load more" }));
  expect(await screen.findByText("Engineering")).toBeInTheDocument();
  expect(screen.getByText("Design")).toBeInTheDocument();
  expect(screen.queryByRole("button", { name: "Load more" })).toBeNull();
});
