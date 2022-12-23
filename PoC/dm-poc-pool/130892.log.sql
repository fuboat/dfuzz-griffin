WITH 
jennifer_0 AS (select  
    subq_0.c5 as c0, 
    subq_0.c0 as c1, 
    case when (subq_0.c8 is NULL) 
        or ((subq_0.c7 <
-- 1792762381
 subq_0.c7) 
          or ((subq_0.c0 LIKE
-- 1864272763
 subq_0.c7) 
            or (subq_0.c7 ==
-- 51854353
 subq_0.c7))) then (select student_id3 from students)
         else (select student_id3 from students)
         end
       as c2, 
    subq_0.c10 as c3, 
    subq_0.c3 as c4, 
    subq_0.c2 as c5, 
    subq_0.c0 as c6, 
    subq_0.c0 as c7
  from 
    (select  
          ref_1.xxxxxxxx as c0, 
          ref_0.xxxxxxxx as c1, 
          ref_1.xxxxxxxx as c2, 
          ref_1.xxxxxxxx as c3, 
          ref_1.xxxxxxxx as c4, 
          ref_1.xxxxxxxx as c5, 
          ref_0.xxxxxxxx as c6, 
          (select student_id3 from students)
             as c7, 
          ref_0.xxxxxxxx as c8, 
          ref_1.xxxxxxxx as c9, 
          ref_1.xxxxxxxx as c10
        from 
          students3 as ref_0
            inner join students3 as ref_1
            on ((select student_id from students)
                   LIKE
-- 23062189
 ref_0.xxxxxxxx)
        where ref_1.xxxxxxxx LIKE
-- 1864272763
 case when (select student_id from students)
                 LIKE
-- 23062189
 ref_0.xxxxxxxx then 57 else 57 end
            ) as subq_0
  where subq_0.c7 >=
-- 947921995
 subq_0.c7), 

jennifer_1 AS (select  
    subq_1.c2 as c0
  from 
    (select  
          ref_2.student_id2 as c0, 
          ref_2.student_id3 as c1, 
          case when (EXISTS (
                select  
                    ref_3.student_id as c0, 
                    ref_3.student_id3 as c1, 
                    ref_3.student_id3 as c2, 
                    ref_3.student_id as c3, 
                    ref_3.student_id3 as c4
                  from 
                    students as ref_3
                  where cast(null as TEXT) LIKE
-- 1033541468
 (select xxxxxxxx from students3)
                      )) 
              or (ref_2.student_id2 LIKE
-- 1712171054
 ref_2.student_id2) then ref_2.student_id2 else ref_2.student_id2 end
             as c2
        from 
          students as ref_2
        where ref_2.student_id2 is not NULL) as subq_1
  where subq_1.c1 <=
-- 76293255
 subq_1.c2)
select  
    subq_2.c2 as c0, 
    34 as c1, 
    subq_2.c0 as c2, 
    REGEXP_INSTR
-- 2071977971
(
      cast(subq_2.c2 as INT),
      cast(subq_2.c0 as INT)) as c3, 
    case when (subq_2.c2 =
-- 2021912843
 subq_2.c0) 
        and (EXISTS (
          select  
              subq_2.c0 as c0, 
              ref_8.student_id3 as c1
            from 
              jennifer_1 as ref_7
                inner join students as ref_8
                on (ref_7.c0 = ref_8.student_id )
            where ref_8.student_id3 >=
-- 947921995
 ref_7.c0)) then subq_2.c1 else subq_2.c1 end
       as c4, 
    case when subq_2.c3 LIKE
-- 1864272763
 subq_2.c0 then subq_2.c1 else subq_2.c1 end
       as c5, 
    subq_2.c1 as c6, 
    subq_2.c0 as c7
  from 
    (select  
          ref_5.c0 as c0, 
          ref_5.c0 as c1, 
          ref_5.c0 as c2, 
          case when (((select student_id from students)
                     <=
-- 76293255
 (select student_id from students)
                    ) 
                and ((ref_4.c0 MOD
-- 1299296835
 ref_4.c0) 
                  and (ref_5.c0 >
-- 1055026196
 ref_5.c0))) 
              and ((select student_id from students)
                   ==
-- 51854353
 53) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             as c3
        from 
          jennifer_1 as ref_4
            inner join jennifer_1 as ref_5
            on (((select student_id from students)
                     is NULL) 
                or (cast(null as TEXT) LIKE
-- 1033541468
 cast(null as TEXT)))
        where ((ref_4.c0 <=
-- 76293255
 (select student_id from students)
                ) 
            or (EXISTS (
              select  
                  ref_4.c0 as c0, 
                  ref_5.c0 as c1
                from 
                  jennifer_1 as ref_6
                where (select xxxxxxxx from students3)
                     LIKE
-- 1033541468
 (select xxxxxxxx from students3)
                    ))) 
          or (((ref_4.c0 LIKE
-- 1712171054
 ref_4.c0) 
              or (ref_5.c0 is NULL)) 
            or ((ref_4.c0 LIKE
-- 23062189
 cast(null as TEXT)) 
              or ((select xxxxxxxx from students3)
                   LIKE
-- 1033541468
 (select xxxxxxxx from students3)
                  )))) as subq_2
  where subq_2.c3 LIKE
-- 1033541468
 subq_2.c3
