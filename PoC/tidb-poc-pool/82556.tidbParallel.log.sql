select  
  subq_0.c1 as c0, 
  subq_0.c1 as c1, 
  subq_0.c1 as c2, 
  subq_0.c1 as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5, 
  32 as c6, 
  case when (((((1<>1)) 
            or ((select xxxxxxxx from students3)
                 LIKE
-- 1580576956
 null)) 
          or ((select xxxxxxxx from students3)
               !=
-- 1057503615
 subq_0.c0)) 
        or (subq_0.c1 *
-- 1334780044
 (select xxxxxxxx from students3)
            )) 
      or (subq_0.c0 is not NULL) then subq_0.c0 else subq_0.c0 end
     as c7, 
  subq_0.c0 as c8, 
  subq_0.c1 as c9, 
  case when subq_0.c0 is not NULL then subq_0.c0 else subq_0.c0 end
     as c10, 
  subq_0.c0 as c11, 
  subq_0.c0 as c12, 
  subq_0.c0 as c13, 
  subq_0.c0 as c14, 
  (select student_id from students)
     as c15, 
  subq_0.c0 as c16, 
  subq_0.c0 as c17, 
  subq_0.c1 as c18, 
  subq_0.c0 as c19, 
  (select student_id4 from students3)
     as c20
from 
  (select  
        ref_1.student_id2 as c0, 
        ref_8.student_id3 as c1
      from 
        students as ref_0
                left join students as ref_1
                on ((1<>1))
              inner join students3 as ref_2
                inner join students as ref_3
                on ((1<>1))
              on (ref_1.student_id2 MOD
-- 235979441
 ref_2.xxxxxxxx)
            inner join students3 as ref_4
                inner join students3 as ref_5
                on (38 MOD
-- 235979441
 ref_5.xxxxxxxx)
              right join students3 as ref_6
              on (ref_5.student_id4 >=
-- 1571049917
 ref_5.ttt)
            on (ref_4.xxxxxxxx !=
-- 1057503615
 ref_1.student_id3)
          left join students as ref_7
            left join students as ref_8
              inner join students as ref_9
              on (ref_9.student_id is not NULL)
            on (ref_7.student_id3 = ref_9.student_id )
          on (ref_3.student_id2 = ref_7.student_id )
      where VALUES
-- 97234636
(
          ref_9.student_id) ^
-- 1654516394
 ref_4.ttt) as subq_0
where (select student_id4 from students3)
     ||
-- 1537113991
 subq_0.c0