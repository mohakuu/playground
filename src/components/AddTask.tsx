import React, { useState } from "react";
import { DraggableItem } from "../types/item";
import { ItemTypes } from "../types/itemTypes";
import { v4 as uuidv4 } from "uuid";
import { Button } from "./ui/button";
import { Textarea } from "./ui/textarea";

type AddTaskProps = {
  displayNone: () => void;
  updateTasks: (arg: DraggableItem, index: number) => void;
  groupName: string;
  index: number;
};

export const AddTask: React.FC<AddTaskProps> = ({
  displayNone,
  updateTasks,
  groupName,
  index,
}) => {
  const [text, setText] = useState("");

  const handleOnChange = (e: React.ChangeEvent<HTMLTextAreaElement>) => {
    setText(e.target.value);
  };

  const handleOnSubmit = () => {
    if (!text) return;
    updateTasks(
      {
        key: uuidv4(),
        groupName: groupName,
        contents: text,
        itemType: ItemTypes.card,
      },
      index
    );
    setText("");
    displayNone();
  };

  return (
    <>
      <div className="">
        <Textarea
          value={text}
          onChange={(e) => handleOnChange(e)}
          className="w-full p-2 text-sm dark:text-gray-900"
        ></Textarea>
        <div className="flex gap-2 my-2">
          <Button
            onClick={() => {
              handleOnSubmit();
            }}
            className={`flex-1 text-sm ${
              text ? "bg-green-500" : "bg-green-200"
            } rounded py-1 px-4 text-white dark:text-gray-900`}
          >
            Add
          </Button>
          <Button
            className="flex-1 rounded bg-gray-200 py-1 px-4 text-sm dark:text-gray-900"
            onClick={() => {
              setText("");
              displayNone();
            }}
          >
            Cancel
          </Button>
        </div>
      </div>
    </>
  );
};