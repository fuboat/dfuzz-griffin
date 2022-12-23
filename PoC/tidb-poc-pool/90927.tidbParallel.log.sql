select  
  ref_3.ttt as c0, 
  subq_2.c4 as c1, 
  subq_0.c0 as c2
from 
  (select  
                ref_0.ttt as c0, 
                ref_0.xxxxxxxx as c1
              from 
                students3 as ref_0
                  inner join students as ref_1
                  on (((1=1)) 
                      and (ref_1.student_id3 >
-- 370751884
 ref_0.xxxxxxxx))
              where ((1<>1)) 
                and ((ref_1.student_id is NULL) 
                  and (ref_0.ttt &
-- 1133126168
 ref_0.xxxxxxxx))) as subq_0
          right join students as ref_2
            inner join students3 as ref_3
              right join students3 as ref_4
              on ((select xxxxxxxx from students3)
                     %
-- 204439060
 (select xxxxxxxx from students3)
                    )
            on (ref_4.ttt |
-- 1799906078
 ref_4.xxxxxxxx)
          on (ref_4.ttt is NULL)
        inner join (select  
              68 as c0
            from 
              students as ref_5
            where ref_5.student_id3 AND
-- 1065261921
 (select student_id4 from students3)
                ) as subq_1
        on (ref_4.ttt &&
-- 512596234
 ref_3.ttt)
      left join students as ref_6
            left join students as ref_7
            on (ref_6.student_id2 /
-- 770477853
 null)
          inner join students3 as ref_8
            right join students3 as ref_9
            on (ref_8.student_id4 AND
-- 1065261921
 ref_8.student_id4)
          on (ref_6.student_id3 is not NULL)
        right join students3 as ref_10
        on (ref_9.ttt XOR
-- 1667134136
 (select xxxxxxxx from students3)
              )
      on ((ref_8.ttt LIKE
-- 487609464
 null) 
          or (subq_0.c1 <>
-- 766221743
 ref_10.ttt))
    right join (select  
          ref_14.student_id4 as c0, 
          ref_12.student_id as c1, 
          ref_11.ttt as c2, 
          ref_12.student_id as c3, 
          ref_11.student_id4 as c4, 
          ref_14.ttt as c5
        from 
          students3 as ref_11
                right join students as ref_12
                on (ref_12.student_id is not NULL)
              inner join students as ref_13
              on ((select xxxxxxxx from students3)
                     AND
-- 661625290
 ref_11.xxxxxxxx)
            left join students3 as ref_14
            on (ref_11.xxxxxxxx >=
-- 1688156489
 ref_11.ttt)
        where ref_14.ttt AND
-- 232103654
 ref_11.xxxxxxxx) as subq_2
    on (subq_0.c1 OR
-- 433142383
 ref_9.xxxxxxxx)
where case when FROM_UNIXTIME
-- 654413323
(
        (select ttt from students3)
          ,
        VALUES
-- 833263497
(
          ref_8.ttt)) <
-- 545320585
 ref_8.xxxxxxxx then ref_4.ttt else ref_4.ttt end
     %
-- 522665740
 ref_10.xxxxxxxx