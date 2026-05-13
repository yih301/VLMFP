(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown gray pink red yellow
  )

  (:init
    (arm-empty)

    (not (is-upright blue))
    (is-upright brown)
    (is-upright gray)
    (is-upright pink)
    (not (is-upright red))
    (is-upright yellow)
    (not (inserted blue))
    (not (inserted brown))
    (inserted gray)
    (not (inserted pink))
    (not (inserted red))
    (not (inserted yellow))

    (depends-on blue brown)
    (depends-on blue brown)
    (depends-on red pink)
    (depends-on red pink)
    (depends-on gray yellow)
    (depends-on gray yellow)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted brown)
      (inserted gray)
      (inserted pink)
      (inserted red)
      (inserted yellow)
    )
  )
)
