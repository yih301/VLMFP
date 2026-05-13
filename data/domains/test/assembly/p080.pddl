(define (problem assembly)
  (:domain assembly)

  (:objects
    brown orange purple red
  )

  (:init
    (arm-empty)

    (is-upright brown)
    (is-upright orange)
    (is-upright purple)
    (is-upright red)
    (inserted brown)
    (not (inserted orange))
    (not (inserted purple))
    (inserted red)

    (depends-on purple brown)
    (depends-on purple brown)
    (depends-on red orange)
    (depends-on red orange)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted orange)
      (inserted purple)
      (inserted red)
    )
  )
)
