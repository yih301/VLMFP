(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown pink purple yellow
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright brown)
    (is-upright pink)
    (is-upright purple)
    (not (is-upright yellow))
    (inserted blue)
    (inserted brown)
    (inserted pink)
    (inserted purple)
    (not (inserted yellow))

    (depends-on blue brown)
    (depends-on blue brown)
    (depends-on pink brown)
    (depends-on pink brown)
    (depends-on yellow blue)
    (depends-on yellow blue)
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
