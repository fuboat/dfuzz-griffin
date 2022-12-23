select  
  COS
-- 194776505
(
    ref_4.xxxxxxxx) as c0, 
  ref_5.student_id2 as c1, 
  ref_4.student_id4 as c2
from 
  (select  
          ref_0.student_id4 as c0
        from 
          students3 as ref_0
        where ((1<>1)) 
          or ((ref_0.ttt is not NULL) 
            or (((ref_0.xxxxxxxx <
-- 867027552
 ref_0.xxxxxxxx) 
                or ((ref_0.ttt is NULL) 
                  or ((ref_0.student_id4 ||
-- 1872132145
 ref_0.xxxxxxxx) 
                    and (((ref_0.student_id4 is NULL) 
                        and ((ref_0.student_id4 &
-- 1786992453
 ref_0.student_id4) 
                          or (ref_0.student_id4 *
-- 1965397077
 ref_0.xxxxxxxx))) 
                      and ((ref_0.student_id4 XOR
-- 745593255
 ref_0.student_id4) 
                        or ((1=1))))))) 
              or ((ref_0.ttt ||
-- 1018216399
 ref_0.xxxxxxxx) 
                or ((1=1)))))) as subq_0
    left join students3 as ref_1
            right join students as ref_2
            on ((1=1))
          right join students as ref_3
            inner join students3 as ref_4
              left join students as ref_5
              on (((ref_4.ttt %
-- 1594547117
 ref_4.xxxxxxxx) 
                    and (ref_5.student_id2 ||
-- 341849571
 (select ttt from students3)
                        )) 
                  or ((ref_4.ttt MOD
-- 2039838784
 ref_4.xxxxxxxx) 
                    and (ref_4.ttt !=
-- 1293682355
 ref_4.xxxxxxxx)))
            on ((ref_3.student_id is NULL) 
                and (ref_3.student_id is NULL))
          on (ref_2.student_id = ref_4.student_id4 )
        right join (select  
              ref_6.xxxxxxxx as c0, 
              ref_6.student_id4 as c1, 
              (select student_id3 from students)
                 as c2, 
              ref_7.student_id2 as c3, 
              ref_7.student_id2 as c4, 
              ref_7.student_id2 as c5, 
              ref_6.ttt as c6, 
              92 as c7
            from 
              students3 as ref_6
                right join students as ref_7
                on (ref_6.student_id4 = ref_7.student_id )
            where ref_6.ttt /
-- 1721366015
 ref_6.ttt) as subq_1
        on (((select xxxxxxxx from students3)
                 <
-- 634373567
 ref_1.ttt) 
            or ((select student_id4 from students3)
                 =
-- 147844475
 ref_1.xxxxxxxx))
      inner join (select  
            26 as c0, 
            ref_8.student_id3 as c1, 
            ref_8.student_id3 as c2, 
            (select student_id4 from students3)
               as c3
          from 
            students as ref_8
          where ref_8.student_id3 OR
-- 209373055
 null) as subq_2
      on ((subq_1.c6 MOD
-- 2039838784
 (select xxxxxxxx from students3)
              ) 
          or (((ref_3.student_id3 <
-- 2003707581
 (select student_id from students)
                  ) 
              and (ref_1.student_id4 is not NULL)) 
            and (subq_1.c0 is not NULL)))
    on (ref_3.student_id <
-- 2003707581
 ref_5.student_id)
where VALUES
-- 2062000084
(
    subq_1.c0) <=
-- 1503590040
 subq_1.c5