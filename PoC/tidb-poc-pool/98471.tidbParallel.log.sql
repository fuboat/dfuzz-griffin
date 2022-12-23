select  
  subq_0.c8 as c0, 
  subq_0.c0 as c1, 
  subq_0.c10 as c2, 
  subq_0.c2 as c3, 
  subq_0.c9 as c4, 
  case when coalesce(null,
        (select xxxxxxxx from students3)
          ) !=
-- 2145174067
 subq_0.c3 then subq_0.c4 else subq_0.c4 end
     as c5, 
  subq_0.c3 as c6, 
  82 as c7, 
  subq_0.c1 as c8
from 
  (select  
        ref_0.student_id2 as c0, 
        ref_0.student_id3 as c1, 
        ref_1.student_id2 as c2, 
        (select student_id3 from students)
           as c3, 
        ref_1.student_id3 as c4, 
        ref_0.student_id as c5, 
        ref_3.student_id4 as c6, 
        ref_3.ttt as c7, 
        29 as c8, 
        ref_1.student_id as c9, 
        ref_2.student_id4 as c10, 
        ref_3.ttt as c11
      from 
        students as ref_0
              inner join students as ref_1
              on (ref_0.student_id3 = ref_1.student_id )
            left join students3 as ref_2
            on ((1<>1))
          right join students3 as ref_3
          on (ref_1.student_id = ref_3.student_id4 )
      where ((1<>1)) 
        or ((ref_3.ttt XOR
-- 993967637
 ref_1.student_id3) 
          or (ref_0.student_id3 %
-- 137806862
 ref_3.xxxxxxxx))) as subq_0
where NULLIF
-- 117413002
(
    subq_0.c4,
    (select xxxxxxxx from students3)
      ) &&
-- 160051528
 case when coalesce(subq_0.c7,
        coalesce(subq_0.c11,
          subq_0.c11)) is NULL then nullif(VALUES
-- 1424415507
(
        subq_0.c4),
      IFNULL
-- 957426576
(
        (select xxxxxxxx from students3)
          ,
        null)) else nullif(VALUES
-- 1424415507
(
        subq_0.c4),
      IFNULL
-- 957426576
(
        (select xxxxxxxx from students3)
          ,
        null)) end
    