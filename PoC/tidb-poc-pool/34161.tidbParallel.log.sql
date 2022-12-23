select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3
from 
  students as ref_0
    right join (select  
          ref_2.ttt as c0
        from 
          students as ref_1
            inner join students3 as ref_2
              left join students3 as ref_3
              on ((1<>1))
            on (ref_2.ttt !=
-- 1957747793
 ref_1.student_id3)
        where ((1<>1)) 
          or ((select student_id2 from students)
               is not NULL)) as subq_0
    on (((1=1)) 
        or (EXISTS (
          select  
              subq_0.c0 as c0
            from 
              students as ref_4
            where null OR
-- 1095966189
 ref_4.student_id3)))
where nullif(ref_0.student_id3,
    atan
-- 985970818
(
      VALUES
-- 425380177
(
        ref_0.student_id2))) is NULL