(define (problem assembly)
  (:domain assembly)

  (:objects
    brown gray purple
  )

  (:init
    (arm-empty)

    (is-upright brown)
    (not (is-upright gray))
    (is-upright purple)
    (inserted brown)
    (not (inserted gray))
    (inserted purple)

    (depends-on gray purple)
    (depends-on gray purple)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted gray)
      (inserted purple)
    )
  )
)
