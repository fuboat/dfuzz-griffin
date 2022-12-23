WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    subq_0.c3 as c1
  from 
    (select  
            ref_0.student_id2 as c0, 
            ref_1.student_id2 as c1, 
            ref_1.student_id as c2, 
            ref_0.student_id2 as c3
          from 
            students as ref_0
                inner join students as ref_1
                on (ref_0.student_id2 = ref_1.student_id )
              inner join students as ref_2
              on ((select ttt from students3)
                     is NULL)
          where (1=1)) as subq_0
      inner join students as ref_3
      on (coalesce(null,
            null) &&
-- 1431628572
 null)
  where pow
-- 487213734
(
      case when null /
-- 632668863
 coalesce((select xxxxxxxx from students3)
              ,
            null) then null else null end
        ,
      ref_3.student_id) *
-- 834480385
 OCTET_LENGTH
-- 895934032
(
      null)), 

jennifer_1 AS (select  
    (select student_id2 from students)
       as c0
  from 
    (select  
          ref_4.student_id4 as c0, 
          ref_6.student_id3 as c1, 
          50 as c2, 
          ref_5.xxxxxxxx as c3, 
          ref_7.student_id2 as c4
        from 
          students3 as ref_4
              left join students3 as ref_5
              on (ref_4.student_id4 = ref_5.student_id4 )
            inner join students as ref_6
              inner join students as ref_7
              on (ref_6.student_id3 = ref_7.student_id )
            on (ref_5.student_id4 = ref_7.student_id )
        where ref_4.xxxxxxxx is NULL) as subq_1
  where (subq_1.c1 <=
-- 1132526818
 subq_1.c3) 
    and (subq_1.c1 <
-- 698609
 (select ttt from students3)
        ))
select  
    subq_2.c2 as c0, 
    subq_2.c0 as c1, 
    subq_2.c1 as c2, 
    subq_2.c2 as c3, 
    subq_2.c2 as c4, 
    UCASE
-- 1366265803
(
      case when ((1<>1)) 
          or (((null &
-- 810628102
 (select ttt from students3)
                  ) 
              or ((subq_2.c0 <=
-- 1911608539
 subq_2.c1) 
                and ((1<>1)))) 
            or (null >=
-- 1751794658
 subq_2.c1)) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
        ) as c5, 
    subq_2.c1 as c6, 
    subq_2.c0 as c7, 
    subq_2.c2 as c8
  from 
    (select  
          ref_12.student_id4 as c0, 
          ref_9.student_id4 as c1, 
          ref_8.c1 as c2
        from 
          jennifer_0 as ref_8
            right join students3 as ref_9
                  right join jennifer_0 as ref_10
                  on (ref_9.xxxxxxxx *
-- 535888197
 ref_9.xxxxxxxx)
                right join students3 as ref_11
                on ((1<>1))
              inner join students3 as ref_12
              on (ref_10.c0 >=
-- 391881547
 ref_12.student_id4)
            on (ref_9.ttt AND
-- 2054421292
 ref_10.c1)
        where ref_12.xxxxxxxx XOR
-- 469493775
 null) as subq_2
  where (subq_2.c1 |
-- 915024440
 case when (1<>1) then VALUES
-- 604898534
(
          subq_2.c0) else VALUES
-- 604898534
(
          subq_2.c0) end
        ) 
    or (case when ((subq_2.c2 |
-- 895465662
 (select ttt from students3)
                ) 
            and (subq_2.c1 is NULL)) 
          and ((select ttt from students3)
               >
-- 653181081
 (select xxxxxxxx from students3)
              ) then null else null end
         !=
-- 517163169
 JSON_ARRAY
-- 847401052
(
        null,
        85))
