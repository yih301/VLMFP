(define (domain assembly)
  (:requirements :strips :typing :negative-preconditions :disjunctive-preconditions :universal-preconditions)  
  
  (:types
    block
  )
  
  (:predicates)
  
  (:action pickup
    :parameters (?block)
    :precondition ()
    :effect ()
  )
  
  (:action putdown
    :parameters (?block)
    :precondition ()
    :effect ()
  )
  
  (:action reorient_to_upright
    :parameters (?block)
    :precondition ()
    :effect ()
  )
  
  (:action reorient_to_horizontal
    :parameters (?block)
    :precondition ()
    :effect ()
  )

  (:action insert
    :parameters (?block)
    :precondition ()
    :effect ()
  )

  (:action unstack
    :parameters (?block)
    :precondition ()
    :effect ()
)
)