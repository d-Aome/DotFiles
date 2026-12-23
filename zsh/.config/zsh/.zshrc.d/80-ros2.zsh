# ROS 2 Humble — only inside the ros2 distrobox
if [[ "$CONTAINER_ID" == "ros2" && -f /opt/ros/humble/setup.zsh ]]; then
  export LANG=en_US.UTF-8
  source /opt/ros/humble/setup.zsh

  # your workspace overlay (must come after the base ROS source)
  ROS_WS=~/ros2_ws
  [[ -f $ROS_WS/install/setup.zsh ]] && source $ROS_WS/install/setup.zsh

  # tab completion for ros2 / colcon in zsh
  autoload -U bashcompinit && bashcompinit
  eval "$(register-python-argcomplete3 ros2)"
  eval "$(register-python-argcomplete3 colcon)"
fi
