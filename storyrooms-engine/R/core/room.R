# ROOM SYSTEM
# Functions for creating individual rooms

#' Create a room
#'
#' @param type Room type ("presentation", "quiz", "data", "timeline")
#' @param content List with room content (images, text, data)
#' @param position Room position in scene
#' @return A room object
#' @export
create_room <- function(type = "presentation",
                       content = list(),
                       position = c(0, 0, 0)) {
  
  # TODO: Implement room creation
  # Will support different room types
  
  room <- list(
    type = type,
    content = content,
    position = position,
    walls = list(),
    objects = list(),
    lighting = list()
  )
  
  class(room) <- c("storyrooms_room", "list")
  return(room)
}

#' Add object to room
#'
#' @param room A room object
#' @param object An object (text, image, chart, etc)
#' @param position Position in room
#' @return Updated room
#' @export
add_object <- function(room, object, position) {
  # TODO: Implement
  room$objects <- append(room$objects, list(object))
  return(room)
}
