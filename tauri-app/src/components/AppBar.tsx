import { invoke } from "@tauri-apps/api";
import { useTaskGroups } from "../hooks/useTaskGroup";
import { useTasks } from "../hooks/useTasks";
import { DraggableItem } from "../types/item";
import { Button } from "./ui/button";

type AppBarProps = {
  tasks: DraggableItem[];
};

const AppBar: React.FC<AppBarProps> = ({ tasks }) => {
  // const [swapTaskGroups, tasks, updateTasks, swapTasks, deleteTasks] =
  //   useTaskGroups();
  // const [tasks, updateTasks, swapTasks, alignTasks, deleteTasks] = useTasks();

  console.log(tasks);
  const save = async () => {
    console.log(tasks);
    await invoke("save_ticket", {
      tickets: tasks,
    });
  };
  return (
    <div className="flex justify-between items-center mb-8 border-b">
      <div className="flex justify-between items-center">
        <FlagIcon className="w-12 h-12 m-2" />
        <span className="text-5xl font-bold">My Kanban</span>
      </div>

      <Button
        className="m-2"
        onClick={() => {
          save();
        }}
      >
        SAVE
      </Button>
    </div>
  );
};

export default AppBar;

function FlagIcon(props) {
  return (
    <svg
      {...props}
      xmlns="http://www.w3.org/2000/svg"
      width="24"
      height="24"
      viewBox="0 0 24 24"
      fill="none"
      stroke="currentColor"
      strokeWidth="2"
      strokeLinecap="round"
      strokeLinejoin="round"
    >
      <path d="M4 15s1-1 4-1 5 2 8 2 4-1 4-1V3s-1 1-4 1-5-2-8-2-4 1-4 1z" />
      <line x1="4" x2="4" y1="22" y2="15" />
    </svg>
  );
}
