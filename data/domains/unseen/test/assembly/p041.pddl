(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown gray green purple red
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright brown)
    (not (is-upright gray))
    (is-upright green)
    (not (is-upright purple))
    (not (is-upright red))
    (not (inserted blue))
    (inserted brown)
    (not (inserted gray))
    (not (inserted green))
    (not (inserted purple))
    (not (inserted red))

    (depends-on blue green)
    (depends-on blue green)
    (depends-on brown purple)
    (depends-on brown purple)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted brown)
      (inserted gray)
      (inserted green)
      (inserted purple)
      (inserted red)
    )
  )
)
