(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown green pink purple yellow
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (not (is-upright brown))
    (is-upright green)
    (not (is-upright pink))
    (is-upright purple)
    (is-upright yellow)
    (inserted blue)
    (not (inserted brown))
    (inserted green)
    (not (inserted pink))
    (not (inserted purple))
    (not (inserted yellow))

    (depends-on blue purple)
    (depends-on blue purple)
    (depends-on pink green)
    (depends-on pink green)
    (depends-on purple green)
    (depends-on purple green)
    (depends-on yellow blue)
    (depends-on yellow blue)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted brown)
      (inserted green)
      (inserted pink)
      (inserted purple)
      (inserted yellow)
    )
  )
)
