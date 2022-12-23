WITH 
jennifer_0 AS (select  
    subq_0.c7 as c0, 
    subq_0.c5 as c1, 
    subq_0.c3 as c2, 
    subq_0.c4 as c3, 
    subq_0.c9 as c4, 
    97 as c5
  from 
    (select  
          (select student_id from students)
             as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id as c2, 
          case when EXISTS (
              select  
                  ref_1.student_id2 as c0, 
                  ref_1.student_id2 as c1, 
                  ref_1.student_id as c2, 
                  ref_0.student_id as c3, 
                  ref_0.student_id2 as c4, 
                  ref_0.student_id as c5, 
                  ref_1.student_id as c6
                from 
                  students as ref_1
                where (ref_1.student_id LIKE
-- 1712268428
 ref_0.student_id2) 
                  and (ref_0.student_id !=
-- 1591776790
 ref_1.student_id)) then ref_0.student_id2 else ref_0.student_id2 end
             as c3, 
          ref_0.student_id as c4, 
          ref_0.student_id2 as c5, 
          ref_0.student_id2 as c6, 
          ref_0.student_id as c7, 
          ref_0.student_id as c8, 
          (select student_id from students)
             as c9
        from 
          students as ref_0
        where (ref_0.student_id !=
-- 1591776790
 ref_0.student_id) 
          or ((select student_id from students)
               <
-- 1542106687
 ref_0.student_id)) as subq_0
  where EXISTS (
    select  
        subq_0.c3 as c0
      from 
        students as ref_2
      where (1=1)))
select  
    ref_3.student_id2 as c0, 
    ref_6.c1 as c1
  from 
    students as ref_3
        right join jennifer_0 as ref_4
        on (ref_4.c4 is NULL)
      inner join students as ref_5
            inner join jennifer_0 as ref_6
            on ((1<>1))
          inner join students as ref_7
          on (ref_6.c4 <=
-- 813592586
 ref_6.c4)
        inner join (select  
              ref_9.student_id as c0, 
              ref_8.student_id as c1, 
              ref_9.student_id as c2
            from 
              students as ref_8
                inner join students as ref_9
                on ((1=1))
            where ref_8.student_id ==
-- 2022337363
 ref_9.student_id) as subq_1
        on (ref_7.student_id = subq_1.c0 )
      on (ref_4.c3 <
-- 1542106687
 (select student_id from students)
            )
  where (1<>1)
