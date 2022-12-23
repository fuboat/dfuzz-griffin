select  
  ref_3.student_id2 as c0
from 
  students as ref_0
        left join students as ref_1
        on (ref_0.student_id3 = ref_1.student_id )
      right join students as ref_2
        inner join students as ref_3
        on (((1<>1)) 
            and ((ref_3.student_id3 is not NULL) 
              or ((select xxxxxxxx from students3)
                   *
-- 2147469841
 null)))
      on (ref_1.student_id3 = ref_2.student_id )
    inner join (select  
          ref_4.student_id as c0, 
          ref_4.student_id2 as c1, 
          ref_4.student_id3 as c2, 
          ref_4.student_id2 as c3, 
          ref_4.student_id3 as c4, 
          ref_4.student_id3 as c5, 
          ref_4.student_id2 as c6, 
          ref_4.student_id2 as c7, 
          ref_4.student_id2 as c8, 
          ref_4.student_id3 as c9, 
          case when (select student_id from students)
                 ||
-- 765326717
 null then ref_4.student_id else ref_4.student_id end
             as c10, 
          ref_4.student_id3 as c11, 
          (select student_id from students)
             as c12, 
          ref_4.student_id3 as c13, 
          ref_4.student_id3 as c14, 
          ref_4.student_id3 as c15, 
          ref_4.student_id2 as c16, 
          ref_4.student_id2 as c17, 
          100 as c18, 
          ref_4.student_id3 as c19, 
          ref_4.student_id3 as c20, 
          15 as c21, 
          ref_4.student_id as c22, 
          ref_4.student_id as c23, 
          ref_4.student_id2 as c24
        from 
          students as ref_4
        where ref_4.student_id3 |
-- 1859031536
 null) as subq_0
    on (null >=
-- 1023457753
 (select ttt from students3)
          )
where case when null >
-- 11614769
 null then (select xxxxxxxx from students3)
       else (select xxxxxxxx from students3)
       end
     &
-- 943947739
 coalesce(case when (select xxxxxxxx from students3)
           /
-- 1939964443
 subq_0.c18 then VALUES
-- 336428585
(
        ref_0.student_id) else VALUES
-- 336428585
(
        ref_0.student_id) end
      ,
    (select ttt from students3)
      )