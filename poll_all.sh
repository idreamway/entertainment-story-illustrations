#!/bin/bash

# 轮询所有图片生成任务
task_ids=(23528 23529 23530 23531 23532 23533 23534 23535 23536 23537 23538 23539 23540 23541 23542 23543 23544 23545 23546 23547 23548 23549 23550 23551 23552 23553 23554 23555 23556 23557)

for i in "${!task_ids[@]}"; do
  index=$((i+1))
  printf -v padded_index "%02d" $index
  task_id="${task_ids[$i]}"
  output="/home/work/dumate/6d2dfb13fed24be991bfea64357448bf/workspace/ses_1843871c0ffe5GRgF7RxMbq3lc/fanbingbing-images/image-${padded_index}.png"
  
  echo "开始轮询图片 $padded_index (task_id: $task_id)"
  python3 /home/work/dumate/6d2dfb13fed24be991bfea64357448bf/workspace/skills/official/baidu-image-gen/scripts/poll.py \
    --task_id "$task_id" \
    --model "dumate-image2.1" \
    --output "$output"
done
