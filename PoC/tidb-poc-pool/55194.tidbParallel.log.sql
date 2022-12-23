select  
  subq_0.c1 as c0, 
  subq_1.c2 as c1
from 
  (select  
          ref_2.xxxxxxxx as c0, 
          OCTET_LENGTH
-- 2122533302
(
            ref_2.xxxxxxxx) as c1
        from 
          students3 as ref_0
              inner join students as ref_1
              on (ref_0.student_id4 MOD
-- 1989806367
 ref_1.student_id2)
            right join students3 as ref_2
            on (ref_1.student_id = ref_2.student_id4 )
        where ref_1.student_id2 *
-- 990892921
 ref_1.student_id2) as subq_0
    inner join (select  
          ref_6.student_id2 as c0, 
          47 as c1, 
          ref_7.student_id3 as c2
        from 
          students as ref_3
              inner join students3 as ref_4
              on (ref_3.student_id3 |
-- 606199759
 ref_3.student_id3)
            inner join students3 as ref_5
                inner join students as ref_6
                on ((ref_6.student_id is not NULL) 
                    or ((ref_6.student_id is NULL) 
                      or (ref_5.ttt is not NULL)))
              inner join students as ref_7
                inner join students as ref_8
                on (ref_7.student_id2 <>
-- 1967681095
 (select ttt from students3)
                      )
              on (ref_5.ttt &
-- 84353895
 ref_5.ttt)
            on (ref_3.student_id <=
-- 1470503465
 ref_5.ttt)
        where ref_5.xxxxxxxx LIKE
-- 733053144
 null) as subq_1
    on (subq_1.c2 &&
-- 1633108117
 subq_1.c0)
where EXISTS (
  select  
      42 as c0, 
      ref_18.ttt as c1, 
      ref_12.student_id4 as c2, 
      ref_18.ttt as c3, 
      ref_15.student_id4 as c4
    from 
      students3 as ref_9
              left join students3 as ref_10
              on ((1<>1))
            inner join students as ref_11
              inner join students3 as ref_12
                inner join students3 as ref_13
                on ((1=1))
              on (((1=1)) 
                  and (subq_0.c1 is NULL))
            on (ref_11.student_id is not NULL)
          inner join students as ref_14
              left join students3 as ref_15
              on (ref_15.xxxxxxxx is NULL)
            right join students as ref_16
            on (((ref_14.student_id3 *
-- 111537764
 ref_15.xxxxxxxx) 
                  or (ref_15.ttt <
-- 1398295499
 subq_0.c0)) 
                and (ref_16.student_id3 XOR
-- 1152645729
 null))
          on ((1<>1))
        left join students as ref_17
            left join students3 as ref_18
              right join students3 as ref_19
              on (subq_0.c0 ||
-- 1464415775
 null)
            on ((ref_17.student_id &
-- 1918502651
 ref_17.student_id2) 
                and ((subq_0.c0 <
-- 1037127828
 2) 
                  and (ref_17.student_id !=
-- 783368690
 ref_18.ttt)))
          left join students as ref_20
          on (ref_17.student_id = ref_20.student_id )
        on (ref_16.student_id2 = ref_18.student_id4 )
    where ref_13.ttt MOD
-- 1081174232
 VALUES
-- 146266066
(
        ref_18.ttt))