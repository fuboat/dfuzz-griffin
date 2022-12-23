select  
  case when ref_6.xxxxxxxx /
-- 1164820174
 ref_3.ttt then ref_7.student_id3 else ref_7.student_id3 end
     as c0, 
  (select student_id4 from students3)
     as c1, 
  ref_9.student_id3 as c2, 
  subq_0.c0 as c3, 
  ref_8.xxxxxxxx as c4, 
  case when ((ref_7.student_id ||
-- 2045156839
 ref_8.xxxxxxxx) 
        and (((ref_3.ttt *
-- 657258062
 ref_8.xxxxxxxx) 
            and (ref_8.ttt <=
-- 971042974
 ref_3.ttt)) 
          and ((1=1)))) 
      and ((select xxxxxxxx from students3)
           MOD
-- 191983739
 coalesce(ref_3.student_id4,
          ref_7.student_id3)) then ref_3.student_id4 else ref_3.student_id4 end
     as c5
from 
  (select  
              ref_1.student_id3 as c0, 
              ref_2.student_id4 as c1
            from 
              students3 as ref_0
                inner join students as ref_1
                  inner join students3 as ref_2
                  on (ref_2.xxxxxxxx MOD
-- 191983739
 ref_1.student_id3)
                on (ref_0.student_id4 = ref_2.student_id4 )
            where ref_0.xxxxxxxx >=
-- 48081041
 ref_0.xxxxxxxx) as subq_0
        inner join students3 as ref_3
          inner join students as ref_4
          on (ref_3.ttt is NULL)
        on (ref_4.student_id3 is NULL)
      left join students as ref_5
          right join students3 as ref_6
              right join students as ref_7
                left join students3 as ref_8
                on (ref_8.ttt %
-- 75313160
 ref_8.student_id4)
              on ((1=1))
            inner join students as ref_9
            on ((1<>1))
          on (ref_5.student_id3 = ref_6.student_id4 )
        inner join (select  
              ref_11.student_id2 as c0, 
              ref_10.student_id3 as c1, 
              ref_11.student_id as c2, 
              (select student_id from students)
                 as c3
            from 
              students as ref_10
                right join students as ref_11
                on (ref_10.student_id2 XOR
-- 94509689
 null)
            where (1<>1)) as subq_1
        on ((ref_6.ttt %
-- 237583429
 ref_6.ttt) 
            and (ref_6.xxxxxxxx *
-- 388876831
 (select xxxxxxxx from students3)
                ))
      on (ref_3.ttt |
-- 1546711646
 case when (1<>1) then ref_8.student_id4 else ref_8.student_id4 end
            )
    inner join (select  
          subq_2.c2 as c0, 
          subq_2.c2 as c1, 
          subq_2.c0 as c2
        from 
          (select  
                ref_12.student_id2 as c0, 
                ref_12.student_id3 as c1, 
                ref_12.student_id2 as c2, 
                ref_12.student_id3 as c3
              from 
                students as ref_12
                  right join students3 as ref_13
                  on (ref_12.student_id2 OR
-- 1638478912
 (select xxxxxxxx from students3)
                        )
              where (1<>1)) as subq_2
        where EXISTS (
          select  
              subq_2.c0 as c0, 
              64 as c1, 
              (select student_id4 from students3)
                 as c2, 
              subq_2.c0 as c3, 
              ref_14.student_id2 as c4, 
              subq_2.c1 as c5
            from 
              students as ref_14
            where (select xxxxxxxx from students3)
                 =
-- 1837592201
 (select ttt from students3)
                )) as subq_3
    on (43 is NULL)
where (ref_9.student_id3 XOR
-- 1691576879
 VALUES
-- 1222382145
(
      ref_6.xxxxxxxx)) 
  or (ref_3.ttt <
-- 131784242
 ref_3.ttt)