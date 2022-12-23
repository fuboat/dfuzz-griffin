WITH 
jennifer_0 AS (select  
    subq_0.c7 as c0, 
    (select student_id2 from students)
       as c1, 
    subq_0.c5 as c2, 
    case when nullif((select ttt from students3)
            ,
          (select ttt from students3)
            ) %
-- 1474529371
 null then subq_0.c1 else subq_0.c1 end
       as c3, 
    subq_0.c15 as c4, 
    ABS
-- 1004832583
(
      subq_0.c13) as c5
  from 
    (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id as c1, 
          3 as c2, 
          ref_0.student_id2 as c3, 
          ref_0.student_id3 as c4, 
          ref_0.student_id2 as c5, 
          (select student_id2 from students)
             as c6, 
          ref_0.student_id3 as c7, 
          ref_0.student_id2 as c8, 
          ref_0.student_id2 as c9, 
          ref_0.student_id3 as c10, 
          ref_0.student_id as c11, 
          ref_0.student_id3 as c12, 
          (select student_id4 from students3)
             as c13, 
          ref_0.student_id as c14, 
          (select student_id2 from students)
             as c15, 
          ref_0.student_id as c16, 
          ref_0.student_id2 as c17, 
          ref_0.student_id3 as c18
        from 
          students as ref_0
        where 79 ||
-- 281727883
 ref_0.student_id3) as subq_0
  where (case when 12 <>
-- 426761527
 (select ttt from students3)
             then null else null end
         <>
-- 1260559764
 (select ttt from students3)
        ) 
    or (null /
-- 1056961810
 null)), 

jennifer_1 AS (select  
    UUID_TO_BIN
-- 247739305
(
      (select xxxxxxxx from students3)
        ,
      case when (1<>1) then null else null end
        ) as c0
  from 
    (select  
          ref_2.student_id as c0, 
          57 as c1, 
          ref_3.student_id as c2, 
          ref_3.student_id2 as c3, 
          ref_2.student_id as c4, 
          ref_3.student_id3 as c5, 
          ref_1.student_id3 as c6, 
          ref_3.student_id3 as c7, 
          case when (1=1) then ref_3.student_id else ref_3.student_id end
             as c8, 
          ref_2.student_id as c9, 
          ref_3.student_id as c10, 
          ref_3.student_id2 as c11, 
          ref_2.student_id2 as c12, 
          ref_3.student_id3 as c13, 
          ref_1.student_id3 as c14
        from 
          students as ref_1
            inner join students as ref_2
              right join students as ref_3
              on (ref_3.student_id <>
-- 2143491591
 ref_3.student_id3)
            on ((select ttt from students3)
                   <=
-- 1640002429
 ref_2.student_id)
        where null <
-- 928046758
 null) as subq_1
  where null |
-- 838452351
 case when subq_1.c11 <
-- 473049339
 (select ttt from students3)
           then case when (select ttt from students3)
             ||
-- 519810318
 case when ((30 is NULL) 
                or (subq_1.c6 /
-- 2086983807
 subq_1.c11)) 
              and (subq_1.c7 XOR
-- 1402779368
 (select ttt from students3)
                  ) then null else null end
             then null else null end
         else case when (select ttt from students3)
             ||
-- 519810318
 case when ((30 is NULL) 
                or (subq_1.c6 /
-- 2086983807
 subq_1.c11)) 
              and (subq_1.c7 XOR
-- 1402779368
 (select ttt from students3)
                  ) then null else null end
             then null else null end
         end
      ), 

jennifer_2 AS (select  
    ref_5.student_id3 as c0
  from 
    students3 as ref_4
      left join students as ref_5
      on (null <>
-- 576245486
 ref_5.student_id3)
  where (EXISTS (
      select  
          coalesce((select student_id3 from students)
              ,
            ref_5.student_id2) as c0, 
          ref_4.student_id4 as c1, 
          ref_6.student_id as c2, 
          concat_ws
-- 637115679
(
            ref_4.xxxxxxxx,
            ref_5.student_id) as c3, 
          ref_4.student_id4 as c4
        from 
          students as ref_6
            inner join students3 as ref_7
            on ((((1=1)) 
                  or ((1=1))) 
                and ((1=1)))
        where (1<>1))) 
    and (((((ref_4.ttt /
-- 1056961810
 ref_4.xxxxxxxx) 
            and (ref_4.xxxxxxxx ||
-- 196233429
 null)) 
          and (ref_5.student_id2 ||
-- 169377985
 null)) 
        and (ref_4.ttt |
-- 1914891902
 ref_5.student_id3)) 
      and ((1<>1))))
select  
    ref_8.student_id3 as c0, 
    subq_2.c0 as c1, 
    subq_2.c2 as c2
  from 
    students as ref_8
        inner join students3 as ref_9
          inner join (select  
                ref_10.c0 as c0, 
                ref_10.c3 as c1, 
                ref_10.c4 as c2, 
                62 as c3, 
                ref_10.c1 as c4
              from 
                jennifer_0 as ref_10
              where null *
-- 643382209
 (select ttt from students3)
                  ) as subq_2
          on (ref_9.ttt XOR
-- 536663264
 ref_9.ttt)
        on (ref_8.student_id = ref_9.student_id4 )
      left join students as ref_11
        right join students as ref_12
        on ((select ttt from students3)
               /
-- 1338803123
 null)
      on (ref_8.student_id3 MOD
-- 693640292
 ref_9.ttt)
  where VALUES
-- 1540493522
(
      ref_11.student_id) <>
-- 1260559764
 ref_9.ttt
