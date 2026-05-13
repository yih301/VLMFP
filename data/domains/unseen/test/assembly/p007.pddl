(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown gray green pink red
  )

  (:init
    (arm-empty)

    (not (is-upright blue))
    (is-upright brown)
    (not (is-upright gray))
    (not (is-upright green))
    (is-upright pink)
    (is-upright red)
    (not (inserted blue))
    (inserted brown)
    (not (inserted gray))
    (not (inserted green))
    (not (inserted pink))
    (not (inserted red))

    (depends-on blue gray)
    (depends-on blue gray)
    (depends-on brown blue)
    (depends-on brown blue)
    (depends-on gray pink)
    (depends-on gray pink)
    (depends-on pink green)
    (depends-on pink green)
    (depends-on red blue)
    (depends-on red blue)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted brown)
      (inserted gray)
      (inserted green)
      (inserted pink)
      (inserted red)
    )
  )
)
