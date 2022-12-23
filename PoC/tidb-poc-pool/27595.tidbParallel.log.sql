select  
  ref_3.xxxxxxxx as c0, 
  ref_16.student_id2 as c1, 
  ref_16.student_id2 as c2, 
  ref_3.student_id4 as c3, 
  ref_5.student_id as c4, 
  subq_0.c1 as c5, 
  ref_6.student_id4 as c6
from 
  students as ref_0
                left join students3 as ref_1
                on (ref_0.student_id2 *
-- 1769130908
 ref_1.ttt)
              inner join students as ref_2
                left join students3 as ref_3
                on ((1=1))
              on (ref_0.student_id2 <
-- 1749024605
 ref_3.xxxxxxxx)
            inner join students as ref_4
                left join students as ref_5
                  inner join students3 as ref_6
                  on (ref_5.student_id2 >=
-- 724241990
 (select ttt from students3)
                        )
                on (ref_4.student_id = ref_5.student_id )
              right join students as ref_7
              on ((ref_6.ttt <=
-- 1485039129
 ref_4.student_id) 
                  and (ref_5.student_id3 is NULL))
            on ((1<>1))
          inner join students as ref_8
            inner join students as ref_9
              right join students3 as ref_10
                left join students as ref_11
                on (ref_11.student_id2 is not NULL)
              on (((1=1)) 
                  or ((1=1)))
            on (ref_8.student_id2 is NULL)
          on (ref_9.student_id2 /
-- 1676267480
 ref_1.xxxxxxxx)
        inner join students as ref_12
        on (ref_6.xxxxxxxx <=
-- 1118791958
 ref_8.student_id2)
      right join students3 as ref_13
        right join students as ref_14
        on (ref_13.student_id4 = ref_14.student_id )
      on (EXISTS (
          select  
              ref_12.student_id2 as c0, 
              (select student_id2 from students)
                 as c1, 
              ref_3.ttt as c2, 
              ref_4.student_id2 as c3
            from 
              students as ref_15
            where (1<>1)))
    inner join students as ref_16
      inner join (select  
            ref_17.student_id as c0, 
            ref_17.student_id2 as c1
          from 
            students as ref_17
          where ref_17.student_id LIKE
-- 1870359979
 null) as subq_0
      on ((((1<>1)) 
            and (subq_0.c0 is not NULL)) 
          or ((select ttt from students3)
               !=
-- 1723810686
 null))
    on (ref_10.xxxxxxxx <
-- 1117830110
 ref_1.xxxxxxxx)
where case when VALUES
-- 1677930180
(
        ref_12.student_id3) MOD
-- 1772054180
 ref_10.xxxxxxxx then ref_4.student_id else ref_4.student_id end
     /
-- 1197882164
 ref_6.ttt