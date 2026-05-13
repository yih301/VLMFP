(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown gray purple
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright brown)
    (is-upright gray)
    (is-upright purple)
    (inserted blue)
    (not (inserted brown))
    (inserted gray)
    (inserted purple)

    (depends-on gray brown)
    (depends-on gray brown)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted brown)
      (inserted gray)
      (inserted purple)
    )
  )
)
