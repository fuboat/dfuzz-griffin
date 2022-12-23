select  
  ref_7.student_id4 as c0, 
  subq_3.c2 as c1, 
  12 as c2, 
  99 as c3
from 
  (select  
            ref_1.student_id3 as c0, 
            ref_3.student_id4 as c1, 
            ref_1.student_id3 as c2
          from 
            students as ref_0
                inner join students as ref_1
                on (EXISTS (
                    select  
                        ref_0.student_id as c0
                      from 
                        students as ref_2
                      where null *
-- 200747796
 (select xxxxxxxx from students3)
                          ))
              inner join students3 as ref_3
              on ((ref_3.xxxxxxxx MOD
-- 1369602726
 ref_3.ttt) 
                  or (ref_3.ttt MOD
-- 500618996
 ref_3.xxxxxxxx))
          where (1=1)) as subq_0
      inner join students3 as ref_4
          right join students as ref_5
            right join students3 as ref_6
              inner join students3 as ref_7
                  right join students as ref_8
                  on (ref_7.ttt &
-- 610515434
 (select student_id4 from students3)
                        )
                right join students as ref_9
                on (ref_8.student_id = ref_9.student_id )
              on (ref_6.ttt = ref_7.ttt )
            on ((1<>1))
          on (ref_6.xxxxxxxx *
-- 350322227
 ref_4.xxxxxxxx)
        right join (select  
                ref_10.student_id as c0, 
                ref_10.student_id2 as c1, 
                (select student_id from students)
                   as c2, 
                ref_10.student_id2 as c3, 
                ref_10.student_id2 as c4, 
                ref_10.student_id as c5
              from 
                students as ref_10
              where (select ttt from students3)
                   |
-- 395279207
 null) as subq_1
          left join students as ref_11
          on (null /
-- 1351797369
 null)
        on (ref_5.student_id2 = ref_11.student_id )
      on ((((subq_1.c3 AND
-- 496060028
 ref_5.student_id2) 
              and (ref_6.xxxxxxxx is not NULL)) 
            and (ref_4.student_id4 is NULL)) 
          and ((ref_7.xxxxxxxx =
-- 195740084
 ref_7.ttt) 
            and ((subq_1.c5 XOR
-- 2039723618
 subq_1.c4) 
              and ((subq_1.c0 !=
-- 1365180540
 ref_11.student_id3) 
                or ((ref_7.xxxxxxxx <
-- 889023311
 ref_7.xxxxxxxx) 
                  or (((1=1)) 
                    or (ref_7.ttt is NULL)))))))
    left join (select  
            ref_12.student_id3 as c0, 
            ref_12.student_id as c1, 
            ref_12.student_id3 as c2
          from 
            students as ref_12
          where (ref_12.student_id2 >=
-- 1309383303
 ref_12.student_id3) 
            or ((select xxxxxxxx from students3)
                 >
-- 1411154259
 null)) as subq_2
      inner join (select  
            21 as c0, 
            ref_13.student_id4 as c1, 
            ref_13.student_id4 as c2, 
            ref_13.xxxxxxxx as c3
          from 
            students3 as ref_13
          where ref_13.xxxxxxxx <=
-- 711845894
 ref_13.xxxxxxxx) as subq_3
      on (subq_3.c2 AND
-- 1192707556
 subq_3.c3)
    on (ref_4.ttt &
-- 610515434
 subq_0.c0)
where encode
-- 1265426865
(
    ref_4.xxxxxxxx,
    case when ref_6.ttt &&
-- 1194953865
 ref_6.xxxxxxxx then subq_3.c3 else subq_3.c3 end
      ) >=
-- 739273303
 VALUES
-- 6555366
(
    ref_8.student_id)