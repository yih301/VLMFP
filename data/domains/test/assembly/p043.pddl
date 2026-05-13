(define (problem assembly)
  (:domain assembly)

  (:objects
    brown gray orange pink purple red
  )

  (:init
    (arm-empty)

    (is-upright brown)
    (is-upright gray)
    (is-upright orange)
    (not (is-upright pink))
    (is-upright purple)
    (is-upright red)
    (inserted brown)
    (not (inserted gray))
    (inserted orange)
    (not (inserted pink))
    (inserted purple)
    (not (inserted red))

    (depends-on red brown)
    (depends-on red brown)
    (depends-on orange brown)
    (depends-on orange brown)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted gray)
      (inserted orange)
      (inserted pink)
      (inserted purple)
      (inserted red)
    )
  )
)
