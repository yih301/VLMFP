(define (domain assembly)
  (:requirements :strips :negative-preconditions :disjunctive-preconditions :universal-preconditions)

  (:predicates
    (holding ?b)
    (arm-empty)
    (is-upright ?b)
    (inserted ?b)
    (depends-on ?b1 ?b2)
  )
  
  (:action pickup
    :parameters (?b)
    :precondition (and
      (arm-empty)
    )
    :effect (and
      (holding ?b)
      (not (arm-empty))
    )
  )
  
  (:action putdown
    :parameters (?b)
    :precondition (and
      (holding ?b)
    )
    :effect (and
      (arm-empty)
      (not (holding ?b))
    )
  )
  
  (:action reorient_to_upright
    :parameters (?b)
    :precondition (and
      (holding ?b)
      (not (is-upright ?b))
    )
    :effect (and
      (is-upright ?b)
    )
  )

  (:action reorient_to_horizontal
    :parameters (?b)
    :precondition (and
      (holding ?b)
      (is-upright ?b)
    )
    :effect (and
      (not (is-upright ?b))
    )
  )
  
  (:action insert
    :parameters (?b)
    :precondition (and
      (holding ?b)
      (is-upright ?b)
      (forall (?b2)
        (imply (depends-on ?b ?b2)
          (inserted ?b2)))
    )
    :effect (and
      (arm-empty)
      (not (holding ?b))
      (inserted ?b)
    )
  )
  
  (:action unstack
    :parameters (?b)
    :precondition (and
      (arm-empty)
      (inserted ?b)
      (forall (?b2)
        (imply (depends-on ?b2 ?b)
          (not (inserted ?b2))))
    )
    :effect (and
      (holding ?b)
      (not (arm-empty))
      (not (inserted ?b))
    )
  )
)