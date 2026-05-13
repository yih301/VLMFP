(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown pink purple yellow
  )

  (:init
    (arm-empty)

    (not (is-upright blue))
    (not (is-upright brown))
    (is-upright pink)
    (is-upright purple)
    (is-upright yellow)
    (not (inserted blue))
    (not (inserted brown))
    (not (inserted pink))
    (inserted purple)
    (not (inserted yellow))

    (depends-on brown blue)
    (depends-on brown blue)
    (depends-on pink blue)
    (depends-on pink blue)
    (depends-on purple pink)
    (depends-on purple pink)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted brown)
      (inserted pink)
      (inserted purple)
      (inserted yellow)
    )
  )
)
