import React, { useState } from "react";
import styles from "./Pagination.module.css";
import SearchIcon from "@mui/icons-material/Search";
import { useLazyQuery, useQuery } from "@apollo/client";
import {
  PAGINATE_FIRST_EMPLOYEE,
  PAGINATE_LAST_EMPLOYEE,
  PAGINATE_DEPARTMENTS,
} from "../queries";
import Grid from "@mui/material/Grid";
const NUM_PAGE = 3;
const Pagination = () => {
  const [first, setFirst] = useState(0);
  const [last, setLast] = useState(0);
  const [paginateFirst, { data: dataFirst, error: errorFirst }] = useLazyQuery(
    PAGINATE_FIRST_EMPLOYEE,
    {
      fetchPolicy: "cache-and-network",
    }
  );
  const [paginateLast, { data: dataLast, error: errorLast }] = useLazyQuery(
    PAGINATE_LAST_EMPLOYEE,
    {
      fetchPolicy: "cache-and-network",
    }
  );
  const {
    data: dataPages,
    error: errorPages,
    loading: loadingPages,
    fetchMore,
  } = useQuery(PAGINATE_DEPARTMENTS, {
    variables: { first: NUM_PAGE, after: null },
    fetchPolicy: "cache-and-network",
  });

  if (loadingPages) return <h1>Loading from server...</h1>;

  const departments = dataPages?.allDepartments;

  return (
    <div>
      <Grid container>
        <Grid item xs={4}>
          <h3>Paginate by first</h3>
          <input
            type="number"
            min="0"
            value={first}
            onChange={(e) => {
              setFirst(Number(e.target.value));
            }}
          />
          <div>
            <SearchIcon
              className={styles.pagination__search}
              onClick={async () => {
                await paginateFirst({
                  variables: {
                    first,
                  },
                });
                setFirst(0);
              }}
            />
          </div>
          <ul className={styles.pagination__list}>
            {errorFirst && <h3>{errorFirst.message}</h3>}
            {dataFirst &&
              dataFirst.allEmployees &&
              dataFirst.allEmployees.edges.map((empl) => (
                <li className={styles.pagination__item} key={empl.node.id}>
                  {empl.node.name}
                  {" / "}
                  {empl.node.joinYear}
                  {" / "}
                  {empl.node.department.deptName}
                </li>
              ))}
          </ul>
        </Grid>
        <Grid item xs={4}>
          <h3>Paginate by last</h3>
          <input
            type="number"
            min="0"
            value={last}
            onChange={(e) => {
              setLast(Number(e.target.value));
            }}
          />
          <div>
            <SearchIcon
              className={styles.pagination__search}
              onClick={async () => {
                await paginateLast({
                  variables: {
                    last,
                  },
                });
                setLast(0);
              }}
            />
          </div>
          <ul className={styles.pagination__list}>
            {errorLast && <h3>{errorLast.message}</h3>}
            {dataLast &&
              dataLast.allEmployees &&
              dataLast.allEmployees.edges.map((empl) => (
                <li className={styles.pagination__item} key={empl.node.id}>
                  {empl.node.name}
                  {" / "}
                  {empl.node.joinYear}
                  {" / "}
                  {empl.node.department.deptName}
                </li>
              ))}
          </ul>
        </Grid>
        <Grid item xs={4}>
          <h3>Pagination load more</h3>
          <ul>
            {errorPages && <h3>{errorPages.message}</h3>}
            {departments?.edges.map(({ node }) => (
              <li className={styles.pagination__item} key={node.id}>
                {node.deptName}
              </li>
            ))}
          </ul>
          {departments?.pageInfo.hasNextPage && (
            <button
              onClick={() => {
                fetchMore({
                  variables: {
                    first: NUM_PAGE,
                    after: departments.pageInfo.endCursor,
                  },
                  updateQuery: (previous, { fetchMoreResult }) => {
                    const nextPage = fetchMoreResult?.allDepartments;
                    if (!nextPage) return previous;

                    return {
                      allDepartments: {
                        ...nextPage,
                        edges: [
                          ...previous.allDepartments.edges,
                          ...nextPage.edges,
                        ],
                      },
                    };
                  },
                });
              }}
            >
              Load more
            </button>
          )}
        </Grid>
      </Grid>
    </div>
  );
};

export default Pagination;
