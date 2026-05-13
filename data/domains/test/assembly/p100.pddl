(define (problem assembly)
  (:domain assembly)

  (:objects
    blue gray orange pink red yellow
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright gray)
    (not (is-upright orange))
    (is-upright pink)
    (not (is-upright red))
    (not (is-upright yellow))
    (not (inserted blue))
    (not (inserted gray))
    (not (inserted orange))
    (inserted pink)
    (not (inserted red))
    (not (inserted yellow))

    (depends-on blue orange)
    (depends-on blue orange)
    (depends-on orange gray)
    (depends-on orange gray)
    (depends-on red gray)
    (depends-on red gray)
    (depends-on yellow gray)
    (depends-on yellow gray)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted gray)
      (inserted orange)
      (inserted pink)
      (inserted red)
      (inserted yellow)
    )
  )
)
