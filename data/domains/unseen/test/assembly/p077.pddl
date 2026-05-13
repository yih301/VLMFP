(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown gray green pink purple
  )

  (:init
    (arm-empty)

    (not (is-upright blue))
    (not (is-upright brown))
    (not (is-upright gray))
    (is-upright green)
    (is-upright pink)
    (is-upright purple)
    (not (inserted blue))
    (not (inserted brown))
    (not (inserted gray))
    (not (inserted green))
    (inserted pink)
    (not (inserted purple))

    (depends-on blue gray)
    (depends-on blue gray)
    (depends-on brown gray)
    (depends-on brown gray)
    (depends-on green blue)
    (depends-on green blue)
    (depends-on pink brown)
    (depends-on pink brown)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted brown)
      (inserted gray)
      (inserted green)
      (inserted pink)
      (inserted purple)
    )
  )
)
