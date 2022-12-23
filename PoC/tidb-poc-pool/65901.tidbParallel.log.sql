select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5
from 
  (select  
        ref_1.student_id as c0
      from 
        students3 as ref_0
            left join students as ref_1
            on ((((null MOD
-- 1941690360
 ref_1.student_id2) 
                    and (((1=1)) 
                      or (ref_0.xxxxxxxx ^
-- 1983614030
 (select ttt from students3)
                          ))) 
                  or (ref_0.ttt <=
-- 1346811305
 ref_1.student_id2)) 
                or (ref_0.xxxxxxxx XOR
-- 2069110699
 ref_0.xxxxxxxx))
          right join students3 as ref_2
            inner join students as ref_3
            on (ref_2.student_id4 = ref_3.student_id )
          on (EXISTS (
              select  
                  ref_1.student_id2 as c0, 
                  (select student_id from students)
                     as c1, 
                  ref_3.student_id2 as c2, 
                  ref_4.student_id3 as c3
                from 
                  students as ref_4
                where (1<>1)))
      where ref_0.xxxxxxxx XOR
-- 394633074
 ref_2.ttt) as subq_0
where ((case when subq_0.c0 &&
-- 1633108117
 subq_0.c0 then null else null end
         AND
-- 661761152
 VALUES
-- 571876647
(
        subq_0.c0)) 
    or ((select ttt from students3)
         ^
-- 773319847
 subq_0.c0)) 
  or ((1=1))