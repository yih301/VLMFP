(define (problem assembly)
  (:domain assembly)

  (:objects
    blue gray orange pink purple red yellow
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (not (is-upright gray))
    (is-upright orange)
    (not (is-upright pink))
    (not (is-upright purple))
    (is-upright red)
    (is-upright yellow)
    (inserted blue)
    (not (inserted gray))
    (not (inserted orange))
    (not (inserted pink))
    (not (inserted purple))
    (inserted red)
    (not (inserted yellow))

    (depends-on orange pink)
    (depends-on orange pink)
    (depends-on pink blue)
    (depends-on pink blue)
    (depends-on purple blue)
    (depends-on purple blue)
    (depends-on red blue)
    (depends-on red blue)
    (depends-on yellow red)
    (depends-on yellow red)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted gray)
      (inserted orange)
      (inserted pink)
      (inserted purple)
      (inserted red)
      (inserted yellow)
    )
  )
)
