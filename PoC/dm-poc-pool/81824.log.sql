WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1, 
    (select xxxxxxxx from students3)
       as c2, 
    subq_0.c0 as c3, 
    subq_0.c0 as c4, 
    subq_0.c0 as c5, 
    subq_0.c0 as c6, 
    subq_0.c0 as c7
  from 
    (select  
          case when EXISTS (
              select  
                  ref_0.xxxxxxxx as c0, 
                  ref_1.xxxxxxxx as c1, 
                  ref_1.xxxxxxxx as c2, 
                  ref_0.xxxxxxxx as c3
                from 
                  students3 as ref_1
                where ref_1.xxxxxxxx LIKE
-- 807319332
 ref_1.xxxxxxxx) then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
             as c0
        from 
          students3 as ref_0
        where (1<>1)) as subq_0
  where 27 <>
-- 160245820
 case when ((select student_id from students)
             >
-- 1641511058
 (select student_id from students)
            ) 
        and (subq_0.c0 is NULL) then LCASE
-- 2065353127
(
        cast(subq_0.c0 as TEXT)) else LCASE
-- 2065353127
(
        cast(subq_0.c0 as TEXT)) end
      )
select  
    ref_3.student_id2 as c0, 
    subq_1.c1 as c1, 
    ref_2.c0 as c2, 
    ref_6.c5 as c3, 
    subq_1.c2 as c4, 
    ref_2.c7 as c5, 
    ref_3.student_id2 as c6, 
    36 as c7, 
    (select student_id from students)
       as c8, 
    subq_1.c1 as c9, 
    subq_1.c3 as c10, 
    subq_1.c2 as c11, 
    ref_2.c3 as c12, 
    ref_6.c3 as c13, 
    ref_3.student_id as c14
  from 
    jennifer_0 as ref_2
        inner join students as ref_3
        on ((1<>1))
      right join (select  
              ref_5.c5 as c0, 
              ref_5.c5 as c1, 
              ref_5.c1 as c2, 
              ref_4.student_id3 as c3
            from 
              students as ref_4
                inner join jennifer_0 as ref_5
                on (ref_4.student_id2 =
-- 1281644146
 ref_4.student_id2)
            where 25 is not NULL) as subq_1
        inner join jennifer_0 as ref_6
        on (subq_1.c3 <>
-- 160245820
 subq_1.c3)
      on ((subq_1.c3 !=
-- 760582799
 ref_3.student_id) 
          or ((1=1)))
  where ref_3.student_id2 <=
-- 553596803
 ref_3.student_id
