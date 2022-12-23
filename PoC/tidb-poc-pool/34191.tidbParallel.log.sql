WITH 
jennifer_0 AS (select  
    (select student_id from students)
       as c0, 
    subq_0.c2 as c1
  from 
    (select  
          ref_0.student_id as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id as c2, 
          (select student_id2 from students)
             as c3, 
          ref_0.student_id3 as c4, 
          ref_0.student_id3 as c5
        from 
          students as ref_0
        where (select ttt from students3)
             OR
-- 2111866225
 ref_0.student_id) as subq_0
  where (EXISTS (
      select  
          ref_1.student_id4 as c0, 
          ref_1.xxxxxxxx as c1
        from 
          students3 as ref_1
        where ref_1.xxxxxxxx MOD
-- 990608995
 ref_1.student_id4)) 
    or ((coalesce(case when (subq_0.c4 &&
-- 875717581
 null) 
              or ((1=1)) then null else null end
            ,
          case when subq_0.c0 AND
-- 2134028943
 (select ttt from students3)
                 then null else null end
            ) /
-- 1197882164
 (select xxxxxxxx from students3)
          ) 
      and ((subq_0.c5 XOR
-- 225627540
 (select xxxxxxxx from students3)
            ) 
        or (subq_0.c3 is not NULL)))), 

jennifer_1 AS (select  
    30 as c0, 
    ref_5.student_id2 as c1, 
    ref_6.student_id2 as c2, 
    subq_1.c1 as c3, 
    ref_3.student_id2 as c4, 
    VALUES
-- 456926754
(
      ref_2.xxxxxxxx) as c5, 
    subq_1.c0 as c6
  from 
    students3 as ref_2
          left join students as ref_3
          on (ref_2.ttt XOR
-- 38267737
 ref_3.student_id)
        inner join students as ref_4
        on (ref_2.xxxxxxxx |
-- 65934396
 ref_3.student_id2)
      left join students as ref_5
          left join students as ref_6
          on (ref_5.student_id3 = ref_6.student_id )
        left join (select  
              ref_7.student_id as c0, 
              ref_7.student_id2 as c1
            from 
              students as ref_7
            where (null MOD
-- 142611409
 null) 
              or (EXISTS (
                select  
                    ref_8.xxxxxxxx as c0, 
                    ref_7.student_id3 as c1, 
                    ref_7.student_id2 as c2, 
                    ref_7.student_id3 as c3, 
                    ref_8.xxxxxxxx as c4
                  from 
                    students3 as ref_8
                  where (1=1)))) as subq_1
        on (subq_1.c0 <>
-- 1118791958
 (select ttt from students3)
              )
      on (ref_2.ttt !=
-- 910045329
 ref_2.xxxxxxxx)
  where ref_2.ttt %
-- 1098526873
 ref_2.ttt), 

jennifer_2 AS (select  
    ref_9.student_id as c0, 
    ref_9.student_id as c1, 
    case when EXISTS (
        select  
            70 as c0, 
            ref_10.xxxxxxxx as c1, 
            ref_10.ttt as c2
          from 
            students3 as ref_10
          where (ref_9.student_id3 &&
-- 1645722402
 ref_9.student_id2) 
            and ((EXISTS (
                select  
                    ref_11.student_id as c0, 
                    ref_9.student_id2 as c1
                  from 
                    students as ref_11
                  where ref_9.student_id2 is not NULL)) 
              and (ref_10.ttt is NULL))) then SEC_TO_TIME
-- 1517471994
(
        ref_9.student_id2) else SEC_TO_TIME
-- 1517471994
(
        ref_9.student_id2) end
       as c2, 
    ref_9.student_id3 as c3
  from 
    students as ref_9
  where ref_9.student_id2 |
-- 2095255472
 (select xxxxxxxx from students3)
      ), 

jennifer_3 AS (select  
    subq_2.c0 as c0, 
    TIMESTAMP
-- 863910364
(
      (select xxxxxxxx from students3)
        ) as c1, 
    subq_2.c3 as c2, 
    (select student_id4 from students3)
       as c3, 
    subq_2.c2 as c4
  from 
    (select  
          ref_12.student_id3 as c0, 
          ref_12.student_id as c1, 
          ref_12.student_id as c2, 
          ref_12.student_id as c3
        from 
          students as ref_12
        where EXISTS (
          select  
              ref_13.student_id2 as c0, 
              ref_12.student_id as c1, 
              ref_13.student_id2 as c2
            from 
              students as ref_13
            where null XOR
-- 1667134136
 (select ttt from students3)
                )) as subq_2
  where (((1=1)) 
      or ((subq_2.c2 is NULL) 
        and (EXISTS (
          select  
              ref_14.student_id2 as c0, 
              ref_14.student_id2 as c1, 
              subq_2.c2 as c2, 
              subq_2.c1 as c3, 
              subq_2.c3 as c4, 
              subq_2.c0 as c5, 
              subq_2.c3 as c6, 
              subq_2.c1 as c7, 
              ref_14.student_id2 as c8
            from 
              students as ref_14
            where (ref_14.student_id3 is NULL) 
              and (null >
-- 130901632
 (select ttt from students3)
                  ))))) 
    and (null >=
-- 346890982
 (select xxxxxxxx from students3)
        ))
select  
    subq_3.c4 as c0, 
    subq_3.c0 as c1, 
    ref_16.c4 as c2, 
    ELT
-- 1988265522
(
      (select xxxxxxxx from students3)
        ,
      ref_16.c5) as c3, 
    subq_3.c2 as c4
  from 
    (select  
            ref_15.c5 as c0, 
            58 as c1, 
            ref_15.c2 as c2, 
            ref_15.c4 as c3, 
            ref_15.c3 as c4, 
            ref_15.c0 as c5
          from 
            jennifer_1 as ref_15
          where ref_15.c4 ^
-- 499684410
 ref_15.c5) as subq_3
      inner join jennifer_1 as ref_16
        left join (select  
              ref_17.c1 as c0, 
              22 as c1
            from 
              jennifer_0 as ref_17
            where ref_17.c1 is not NULL) as subq_4
        on ((1=1))
      on (subq_3.c4 = subq_4.c0 )
  where subq_4.c1 &
-- 176928911
 null
