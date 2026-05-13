(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown gray purple red
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright brown)
    (is-upright gray)
    (is-upright purple)
    (is-upright red)
    (inserted blue)
    (inserted brown)
    (not (inserted gray))
    (inserted purple)
    (inserted red)

    (depends-on blue purple)
    (depends-on blue purple)
    (depends-on brown blue)
    (depends-on brown blue)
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
      (inserted red)
    )
  )
)
