select  
  case when subq_1.c0 >
-- 1566288819
 ref_9.ttt then subq_1.c1 else subq_1.c1 end
     as c0, 
  subq_1.c1 as c1, 
  ref_6.xxxxxxxx as c2, 
  ref_1.student_id3 as c3
from 
  (select  
              ref_0.ttt as c0, 
              ref_0.student_id4 as c1, 
              ref_0.ttt as c2
            from 
              students3 as ref_0
            where ref_0.ttt &
-- 84353895
 ref_0.ttt) as subq_0
        right join students as ref_1
        on (ref_1.student_id3 OR
-- 885799631
 subq_0.c1)
      right join (select  
            17 as c0, 
            ref_2.ttt as c1
          from 
            students3 as ref_2
                inner join students3 as ref_3
                on (ref_3.ttt /
-- 1960709859
 ref_3.ttt)
              inner join students3 as ref_4
              on (ref_2.ttt *
-- 1373226340
 ref_4.xxxxxxxx)
          where ref_2.xxxxxxxx >
-- 1017679567
 null) as subq_1
      on (EXISTS (
          select  
              subq_1.c0 as c0, 
              ref_1.student_id3 as c1, 
              subq_1.c0 as c2, 
              subq_0.c1 as c3, 
              subq_0.c1 as c4, 
              subq_1.c0 as c5
            from 
              students3 as ref_5
            where ref_5.ttt *
-- 112805732
 ref_5.ttt))
    right join students3 as ref_6
      inner join (select  
              ref_8.student_id3 as c0, 
              ref_8.student_id as c1, 
              ref_8.student_id2 as c2
            from 
              students3 as ref_7
                left join students as ref_8
                on ((ref_7.xxxxxxxx <>
-- 1856669179
 ref_7.ttt) 
                    and (ref_7.student_id4 XOR
-- 1983228458
 ref_7.xxxxxxxx))
            where ref_8.student_id3 OR
-- 885799631
 ref_7.student_id4) as subq_2
        left join students3 as ref_9
          inner join students as ref_10
            right join students as ref_11
            on (((ref_10.student_id XOR
-- 1282648518
 ref_10.student_id3) 
                  and ((select student_id from students)
                       =
-- 719346228
 ref_11.student_id)) 
                or (ref_10.student_id2 /
-- 1875335928
 null))
          on (ref_9.xxxxxxxx is NULL)
        on (ref_9.ttt *
-- 1373226340
 ref_9.xxxxxxxx)
      on ((select xxxxxxxx from students3)
             *
-- 1275373743
 ref_6.xxxxxxxx)
    on (subq_2.c2 !=
-- 1365180540
 (select student_id4 from students3)
          )
where (ref_10.student_id !=
-- 783368690
 VALUES
-- 1001271361
(
      ref_9.xxxxxxxx)) 
  or (ref_9.xxxxxxxx AND
-- 828388027
 null)