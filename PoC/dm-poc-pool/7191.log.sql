WITH 
jennifer_0 AS (select  
    subq_1.c13 as c0, 
    78 as c1
  from 
    students as ref_0
          inner join students as ref_1
          on (ref_1.student_id is NULL)
        right join (select  
              ref_2.student_id2 as c0, 
              ref_2.student_id as c1, 
              ref_2.student_id as c2, 
              ref_2.student_id as c3, 
              (select student_id2 from students)
                 as c4, 
              ref_2.student_id2 as c5, 
              ref_2.student_id2 as c6, 
              ref_2.student_id2 as c7, 
              ref_2.student_id as c8, 
              ref_2.student_id as c9, 
              ref_2.student_id as c10, 
              ref_2.student_id2 as c11, 
              ref_2.student_id as c12, 
              ref_2.student_id2 as c13, 
              ref_2.student_id2 as c14, 
              ref_2.student_id2 as c15, 
              ref_2.student_id as c16, 
              ref_2.student_id2 as c17, 
              ref_2.student_id as c18, 
              ref_2.student_id as c19, 
              ref_2.student_id2 as c20, 
              ref_2.student_id2 as c21, 
              ref_2.student_id2 as c22, 
              ref_2.student_id as c23
            from 
              students as ref_2
            where ref_2.student_id <
-- 1887351315
 ref_2.student_id) as subq_0
        on (subq_0.c2 ==
-- 63345929
 subq_0.c12)
      inner join (select  
            ref_3.student_id2 as c0, 
            ref_3.student_id as c1, 
            ref_3.student_id2 as c2, 
            ref_3.student_id2 as c3, 
            ref_3.student_id as c4, 
            76 as c5, 
            ref_3.student_id as c6, 
            ref_3.student_id2 as c7, 
            ref_3.student_id as c8, 
            ref_3.student_id2 as c9, 
            ref_3.student_id2 as c10, 
            ref_3.student_id as c11, 
            ref_3.student_id2 as c12, 
            ref_3.student_id as c13, 
            ref_3.student_id as c14
          from 
            students as ref_3
          where ref_3.student_id is NULL) as subq_1
      on (subq_0.c2 >
-- 597187635
 subq_0.c10)
  where subq_0.c18 >
-- 597187635
 subq_0.c16), 

jennifer_1 AS (select  
    case when EXISTS (
        select  
            subq_2.c0 as c0, 
            subq_2.c0 as c1
          from 
            students as ref_6
          where subq_2.c0 >
-- 597187635
 subq_2.c0) then case when subq_2.c0 <=
-- 1618012450
 subq_2.c0 then subq_2.c0 else subq_2.c0 end
         else case when subq_2.c0 <=
-- 1618012450
 subq_2.c0 then subq_2.c0 else subq_2.c0 end
         end
       as c0
  from 
    (select  
          case when (ref_4.student_id2 LIKE
-- 63603166
 ref_4.student_id) 
              or (EXISTS (
                select  
                    ref_4.student_id as c0, 
                    ref_4.student_id2 as c1, 
                    ref_5.student_id as c2, 
                    ref_4.student_id as c3, 
                    ref_4.student_id2 as c4
                  from 
                    students as ref_5
                  where ref_5.student_id LIKE
-- 931908009
 ref_4.student_id)) then ref_4.student_id else ref_4.student_id end
             as c0
        from 
          students as ref_4
        where (select student_id from students)
             ==
-- 63345929
 cast(null as DOUBLE)) as subq_2
  where (cast(coalesce(case when subq_2.c0 >
-- 597187635
 subq_2.c0 then cast(null as TEXT) else cast(null as TEXT) end
          ,
        cast(coalesce((select student_id2 from students)
            ,
          cast(null as TEXT)) as TEXT)) as TEXT) LIKE
-- 63603166
 subq_2.c0) 
    and (case when ((subq_2.c0 is not NULL) 
            and (subq_2.c0 <
-- 1887351315
 subq_2.c0)) 
          or ((select student_id from students)
               LIKE
-- 931908009
 subq_2.c0) then subq_2.c0 else subq_2.c0 end
         is NULL))
select  
    16 as c0
  from 
    students as ref_7
      inner join jennifer_1 as ref_8
      on (EXISTS (
          select  
              ref_7.student_id2 as c0, 
              ref_7.student_id2 as c1
            from 
              jennifer_1 as ref_9
            where ref_9.c0 MOD
-- 852506444
 ref_8.c0))
  where ref_7.student_id =
-- 1228964479
 ref_8.c0
