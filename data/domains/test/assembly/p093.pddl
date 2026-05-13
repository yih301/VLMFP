(define (problem assembly)
  (:domain assembly)

  (:objects
    brown orange pink purple red yellow
  )

  (:init
    (arm-empty)

    (is-upright brown)
    (is-upright orange)
    (is-upright pink)
    (is-upright purple)
    (is-upright red)
    (is-upright yellow)
    (not (inserted brown))
    (inserted orange)
    (not (inserted pink))
    (not (inserted purple))
    (not (inserted red))
    (inserted yellow)

    (depends-on brown yellow)
    (depends-on brown yellow)
    (depends-on pink yellow)
    (depends-on pink yellow)
    (depends-on red yellow)
    (depends-on red yellow)
    (depends-on orange red)
    (depends-on orange red)
    (depends-on purple brown)
    (depends-on purple brown)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted orange)
      (inserted pink)
      (inserted purple)
      (inserted red)
      (inserted yellow)
    )
  )
)
