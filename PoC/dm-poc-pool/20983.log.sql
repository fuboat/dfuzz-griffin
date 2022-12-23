WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1, 
    subq_0.c0 as c2, 
    REPLICATE
-- 460467935
(
      cast(subq_0.c0 as INT),
      cast(subq_0.c0 as INT)) as c3, 
    subq_0.c0 as c4, 
    subq_0.c0 as c5, 
    subq_0.c0 as c6
  from 
    (select  
          case when EXISTS (
              select  
                  ref_1.student_id3 as c0
                from 
                  students as ref_1
                where ref_0.student_id3 LIKE
-- 1535589735
 ref_1.student_id2) then ref_0.student_id2 else ref_0.student_id2 end
             as c0
        from 
          students as ref_0
        where ref_0.student_id is not NULL) as subq_0
  where subq_0.c0 >=
-- 1645803002
 subq_0.c0)
select  
    ref_4.xxxxxxxx as c0
  from 
    students3 as ref_2
          left join jennifer_0 as ref_3
          on (ref_2.xxxxxxxx is not NULL)
        inner join students3 as ref_4
        on ((1=1))
      left join jennifer_0 as ref_5
      on (ref_3.c5 = ref_5.c0 )
  where ref_5.c5 is not NULL
