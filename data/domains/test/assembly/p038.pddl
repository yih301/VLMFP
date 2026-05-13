(define (problem assembly)
  (:domain assembly)

  (:objects
    orange pink purple yellow
  )

  (:init
    (arm-empty)

    (not (is-upright orange))
    (not (is-upright pink))
    (is-upright purple)
    (not (is-upright yellow))
    (not (inserted orange))
    (not (inserted pink))
    (inserted purple)
    (not (inserted yellow))

    (depends-on orange yellow)
    (depends-on orange yellow)
    (depends-on pink orange)
    (depends-on pink orange)
    (depends-on purple yellow)
    (depends-on purple yellow)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted orange)
      (inserted pink)
      (inserted purple)
      (inserted yellow)
    )
  )
)
