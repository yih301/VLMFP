(define (problem assembly)
  (:domain assembly)

  (:objects
    brown orange pink purple yellow
  )

  (:init
    (arm-empty)

    (is-upright brown)
    (is-upright orange)
    (is-upright pink)
    (is-upright purple)
    (is-upright yellow)
    (inserted brown)
    (inserted orange)
    (not (inserted pink))
    (inserted purple)
    (inserted yellow)

    (depends-on purple orange)
    (depends-on purple orange)
    (depends-on brown yellow)
    (depends-on brown yellow)
    (depends-on pink yellow)
    (depends-on pink yellow)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted orange)
      (inserted pink)
      (inserted purple)
      (inserted yellow)
    )
  )
)
