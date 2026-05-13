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
    (inserted gray)
    (inserted purple)
    (not (inserted red))

    (depends-on blue brown)
    (depends-on blue brown)
    (depends-on gray brown)
    (depends-on gray brown)
    (depends-on red blue)
    (depends-on red blue)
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
