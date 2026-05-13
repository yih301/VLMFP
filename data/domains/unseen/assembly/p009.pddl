(define (problem assembly)
  (:domain assembly)

  (:objects
    blue gray pink red yellow
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright gray)
    (is-upright pink)
    (is-upright red)
    (is-upright yellow)
    (inserted blue)
    (inserted gray)
    (inserted pink)
    (inserted red)
    (not (inserted yellow))

    (depends-on blue pink)
    (depends-on blue pink)
    (depends-on gray pink)
    (depends-on gray pink)
    (depends-on yellow red)
    (depends-on yellow red)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted gray)
      (inserted pink)
      (inserted red)
      (inserted yellow)
    )
  )
)
