(define (problem assembly)
  (:domain assembly)

  (:objects
    brown orange pink red yellow
  )

  (:init
    (arm-empty)

    (not (is-upright brown))
    (is-upright orange)
    (is-upright pink)
    (not (is-upright red))
    (is-upright yellow)
    (not (inserted brown))
    (inserted orange)
    (not (inserted pink))
    (not (inserted red))
    (inserted yellow)

    (depends-on orange yellow)
    (depends-on orange yellow)
    (depends-on pink orange)
    (depends-on pink orange)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted orange)
      (inserted pink)
      (inserted red)
      (inserted yellow)
    )
  )
)
