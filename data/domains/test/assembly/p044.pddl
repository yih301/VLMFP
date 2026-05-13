(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown green pink purple
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright brown)
    (not (is-upright green))
    (is-upright pink)
    (not (is-upright purple))
    (inserted blue)
    (not (inserted brown))
    (not (inserted green))
    (inserted pink)
    (not (inserted purple))

    (depends-on blue purple)
    (depends-on blue purple)
    (depends-on brown purple)
    (depends-on brown purple)
    (depends-on pink purple)
    (depends-on pink purple)
    (depends-on purple green)
    (depends-on purple green)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted brown)
      (inserted green)
      (inserted pink)
      (inserted purple)
    )
  )
)
