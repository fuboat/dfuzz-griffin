WITH 
jennifer_0 AS (select  
    case when null <
-- 2060563645
 null then ref_0.student_id2 else ref_0.student_id2 end
       as c0
  from 
    students as ref_0
  where case when ((select ttt from students3)
             >=
-- 76912470
 null) 
        or (ref_0.student_id ||
-- 1126737257
 nullif((select xxxxxxxx from students3)
              ,
            null)) then null else null end
       *
-- 296638053
 (select xxxxxxxx from students3)
      ), 

jennifer_1 AS (select  
    ref_5.student_id as c0
  from 
    (select  
            ref_1.xxxxxxxx as c0, 
            ref_1.student_id4 as c1, 
            ref_1.xxxxxxxx as c2, 
            ref_1.student_id4 as c3, 
            32 as c4, 
            ref_1.student_id4 as c5
          from 
            students3 as ref_1
          where EXISTS (
            select  
                ref_1.xxxxxxxx as c0, 
                ref_3.student_id4 as c1
              from 
                students as ref_2
                  left join students3 as ref_3
                  on (ref_2.student_id = ref_3.student_id4 )
              where EXISTS (
                select  
                    ref_1.xxxxxxxx as c0
                  from 
                    students as ref_4
                  where ref_3.xxxxxxxx *
-- 185402260
 ref_1.ttt))) as subq_0
      right join students as ref_5
        inner join students3 as ref_6
          inner join students as ref_7
          on (ref_7.student_id3 <=
-- 546677694
 ref_6.ttt)
        on (ref_5.student_id3 = ref_6.student_id4 )
      on ((1<>1))
  where (ref_6.xxxxxxxx !=
-- 498900178
 ref_6.ttt) 
    and ((1<>1)))
select  
    subq_1.c1 as c0, 
    subq_1.c1 as c1, 
    subq_1.c2 as c2, 
    subq_1.c0 as c3, 
    subq_1.c1 as c4, 
    TIMEDIFF
-- 1828386697
(
      null,
      subq_1.c1) as c5, 
    subq_1.c2 as c6, 
    subq_1.c4 as c7, 
    subq_1.c2 as c8, 
    subq_1.c3 as c9
  from 
    (select  
          QUOTE
-- 2045733237
(
            ref_9.xxxxxxxx) as c0, 
          ref_11.c0 as c1, 
          ref_8.c0 as c2, 
          INSTR
-- 842125276
(
            ref_9.student_id4,
            ref_9.ttt) as c3, 
          ref_11.c0 as c4
        from 
          jennifer_1 as ref_8
            inner join students3 as ref_9
                inner join jennifer_0 as ref_10
                on (ref_9.ttt &&
-- 2112528260
 ref_9.ttt)
              left join jennifer_1 as ref_11
              on ((1=1))
            on (ref_9.ttt *
-- 674087531
 ref_9.ttt)
        where (select ttt from students3)
             /
-- 1372914363
 ref_9.xxxxxxxx) as subq_1
  where ((subq_1.c0 !=
-- 1310057911
 subq_1.c1) 
      or (EXISTS (
        select  
            ref_13.student_id3 as c0
          from 
            jennifer_0 as ref_12
              left join students as ref_13
              on (null <>
-- 773273718
 (select xxxxxxxx from students3)
                    )
          where (select xxxxxxxx from students3)
               %
-- 1735477699
 subq_1.c0))) 
    and (coalesce(coalesce(null,
          (select xxxxxxxx from students3)
            ),
        VALUES
-- 218233570
(
          subq_1.c3)) <=
-- 1651945308
 subq_1.c4)
