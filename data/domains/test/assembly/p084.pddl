(define (problem assembly)
  (:domain assembly)

  (:objects
    brown gray pink red yellow
  )

  (:init
    (arm-empty)

    (not (is-upright brown))
    (is-upright gray)
    (is-upright pink)
    (is-upright red)
    (not (is-upright yellow))
    (not (inserted brown))
    (not (inserted gray))
    (inserted pink)
    (inserted red)
    (not (inserted yellow))

    (depends-on brown gray)
    (depends-on brown gray)
    (depends-on gray red)
    (depends-on gray red)
    (depends-on red pink)
    (depends-on red pink)
    (depends-on yellow gray)
    (depends-on yellow gray)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted gray)
      (inserted pink)
      (inserted red)
      (inserted yellow)
    )
  )
)
