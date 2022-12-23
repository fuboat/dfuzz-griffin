WITH 
jennifer_0 AS (select  
    case when case when EXISTS (
            select  
                ref_0.student_id as c0
              from 
                students as ref_1
              where (1=1)) then null else null end
           &
-- 1036140795
 case when (1<>1) then ref_0.student_id3 else ref_0.student_id3 end
           then ref_0.student_id else ref_0.student_id end
       as c0, 
    coalesce(ref_0.student_id,
      ref_0.student_id2) as c1, 
    ref_0.student_id as c2, 
    ref_0.student_id3 as c3, 
    ref_0.student_id2 as c4, 
    ref_0.student_id3 as c5, 
    42 as c6, 
    coalesce(10,
      ref_0.student_id) as c7, 
    ref_0.student_id3 as c8, 
    ref_0.student_id2 as c9
  from 
    students as ref_0
  where (1=1))
select  
    ref_9.student_id2 as c0, 
    nullif(coalesce(subq_0.c0,
        7),
      ref_3.student_id) as c1
  from 
    students3 as ref_2
            left join students as ref_3
            on (ref_3.student_id3 is not NULL)
          right join students as ref_4
            inner join students as ref_5
            on (EXISTS (
                select  
                    ref_4.student_id2 as c0
                  from 
                    students3 as ref_6
                  where (ref_6.xxxxxxxx AND
-- 559301039
 ref_6.ttt) 
                    and ((1=1))))
          on (ref_2.xxxxxxxx &
-- 1036140795
 ref_5.student_id)
        right join (select distinct 
                ref_7.student_id4 as c0, 
                ref_7.student_id4 as c1
              from 
                students3 as ref_7
              where ref_7.student_id4 >
-- 630668850
 ref_7.student_id4) as subq_0
          inner join students as ref_8
            right join students as ref_9
            on ((select xxxxxxxx from students3)
                   <
-- 1450573622
 null)
          on ((1<>1))
        on (ref_2.xxxxxxxx XOR
-- 410228794
 (select xxxxxxxx from students3)
              )
      inner join students as ref_10
      on (ref_2.xxxxxxxx |
-- 151519934
 VALUES
-- 1942739003
(
            ref_3.student_id2))
  where ref_4.student_id2 is NULL
