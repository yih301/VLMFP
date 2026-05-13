(define (problem assembly)
  (:domain assembly)

  (:objects
    blue gray green purple red
  )

  (:init
    (arm-empty)

    (not (is-upright blue))
    (not (is-upright gray))
    (is-upright green)
    (is-upright purple)
    (is-upright red)
    (not (inserted blue))
    (not (inserted gray))
    (inserted green)
    (not (inserted purple))
    (not (inserted red))

    (depends-on purple red)
    (depends-on purple red)
    (depends-on red green)
    (depends-on red green)
    (depends-on blue red)
    (depends-on blue red)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted gray)
      (inserted green)
      (inserted purple)
      (inserted red)
    )
  )
)
