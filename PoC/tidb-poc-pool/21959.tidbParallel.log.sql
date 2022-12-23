select  
  ref_9.student_id as c0, 
  ref_19.student_id4 as c1, 
  case when ref_11.xxxxxxxx ||
-- 734535490
 ref_6.xxxxxxxx then ref_0.student_id2 else ref_0.student_id2 end
     as c2, 
  ref_22.student_id3 as c3, 
  ref_22.student_id2 as c4, 
  ref_1.ttt as c5, 
  ref_7.student_id3 as c6
from 
  students as ref_0
              inner join students3 as ref_1
              on (ref_1.ttt OR
-- 1300083997
 (select xxxxxxxx from students3)
                    )
            inner join students as ref_2
            on (ref_0.student_id = ref_2.student_id )
          right join students as ref_3
                right join students3 as ref_4
                on ((((1=1)) 
                      or ((ref_3.student_id3 OR
-- 1886795061
 ref_4.ttt) 
                        or ((1=1)))) 
                    or (ref_4.student_id4 |
-- 1663174822
 ref_4.ttt))
              inner join students3 as ref_5
                right join students3 as ref_6
                on (ref_6.student_id4 AND
-- 1530975581
 ref_5.xxxxxxxx)
              on (ref_4.ttt = ref_5.ttt )
            right join students as ref_7
              inner join students as ref_8
                right join students as ref_9
                on (ref_8.student_id = ref_9.student_id )
              on (null <=
-- 338579220
 (select xxxxxxxx from students3)
                    )
            on (ref_8.student_id &&
-- 945052125
 ref_5.ttt)
          on (ref_5.ttt <
-- 976336517
 ref_4.ttt)
        left join (select  
              ref_10.student_id3 as c0, 
              ref_10.student_id2 as c1
            from 
              students as ref_10
            where ref_10.student_id3 <
-- 1217141830
 (select ttt from students3)
                ) as subq_0
        on ((1<>1))
      left join students3 as ref_11
      on (ref_9.student_id2 = ref_11.student_id4 )
    right join students3 as ref_12
            left join students as ref_13
            on (EXISTS (
                select  
                    ref_14.student_id4 as c0, 
                    ref_13.student_id3 as c1, 
                    (select student_id2 from students)
                       as c2, 
                    ref_14.xxxxxxxx as c3, 
                    ref_12.xxxxxxxx as c4, 
                    ref_13.student_id3 as c5, 
                    ref_14.ttt as c6, 
                    38 as c7, 
                    ref_14.ttt as c8, 
                    ref_13.student_id as c9
                  from 
                    students3 as ref_14
                  where (1<>1)))
          inner join students as ref_15
          on (ref_13.student_id3 = ref_15.student_id )
        inner join students3 as ref_16
        on (ref_12.ttt = ref_16.ttt )
      inner join (select  
              ref_17.student_id3 as c0
            from 
              students as ref_17
            where ((select xxxxxxxx from students3)
                   LIKE
-- 1696716096
 null) 
              or (null =
-- 1108310141
 (select ttt from students3)
                  )) as subq_1
        inner join students3 as ref_18
          right join students3 as ref_19
            inner join students as ref_20
              inner join students3 as ref_21
                inner join students as ref_22
                on (ref_21.student_id4 is not NULL)
              on (ref_22.student_id3 >=
-- 812544342
 ref_22.student_id3)
            on (EXISTS (
                select  
                    ref_20.student_id2 as c0, 
                    ref_22.student_id2 as c1, 
                    ref_23.student_id4 as c2, 
                    ref_23.student_id4 as c3, 
                    ref_19.ttt as c4, 
                    ref_19.student_id4 as c5, 
                    ref_19.ttt as c6, 
                    (select student_id4 from students3)
                       as c7, 
                    ref_22.student_id3 as c8, 
                    ref_19.xxxxxxxx as c9, 
                    ref_19.ttt as c10
                  from 
                    students3 as ref_23
                  where EXISTS (
                    select  
                        ref_20.student_id2 as c0, 
                        ref_20.student_id2 as c1, 
                        ref_23.ttt as c2, 
                        ref_24.student_id3 as c3, 
                        ref_21.student_id4 as c4, 
                        ref_21.xxxxxxxx as c5, 
                        43 as c6, 
                        ref_22.student_id as c7, 
                        ref_19.ttt as c8, 
                        ref_22.student_id as c9
                      from 
                        students as ref_24
                      where (1<>1))))
          on (ref_21.xxxxxxxx /
-- 1960452834
 ref_19.ttt)
        on (ref_22.student_id2 /
-- 1422442212
 (select ttt from students3)
              )
      on (ref_13.student_id2 = ref_22.student_id )
    on (ref_21.student_id4 >
-- 1329549981
 ref_8.student_id3)
where VALUES
-- 1145271168
(
    ref_5.student_id4) MOD
-- 1876808796
 ref_11.xxxxxxxx