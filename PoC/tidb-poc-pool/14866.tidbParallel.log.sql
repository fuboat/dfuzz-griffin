WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0, 
    subq_0.c2 as c1, 
    subq_0.c1 as c2, 
    subq_0.c4 as c3, 
    26 as c4, 
    case when (EXISTS (
          select  
              subq_0.c3 as c0, 
              ref_4.student_id as c1, 
              subq_0.c4 as c2, 
              subq_0.c0 as c3, 
              (select student_id from students)
                 as c4, 
              66 as c5, 
              ref_4.student_id as c6, 
              ref_4.student_id2 as c7, 
              ref_4.student_id as c8
            from 
              students as ref_4
            where (subq_0.c3 is NULL) 
              or (((select ttt from students3)
                     XOR
-- 1809738985
 (select ttt from students3)
                    ) 
                or (((1<>1)) 
                  and (null <=
-- 1910528474
 (select ttt from students3)
                      ))))) 
        or (subq_0.c4 is not NULL) then subq_0.c0 else subq_0.c0 end
       as c5, 
    nullif(67,
      subq_0.c3) as c6, 
    subq_0.c3 as c7, 
    subq_0.c3 as c8, 
    TIMESTAMP
-- 1766070586
(
      subq_0.c0,
      null) as c9, 
    subq_0.c0 as c10, 
    subq_0.c2 as c11, 
    subq_0.c3 as c12, 
    subq_0.c4 as c13, 
    subq_0.c0 as c14, 
    subq_0.c0 as c15
  from 
    (select  
          ref_1.student_id4 as c0, 
          ref_0.student_id3 as c1, 
          ref_0.student_id2 as c2, 
          ref_3.student_id4 as c3, 
          ref_1.student_id4 as c4
        from 
          students as ref_0
              left join students3 as ref_1
                inner join students as ref_2
                on (ref_1.student_id4 = ref_2.student_id )
              on (ref_2.student_id2 ^
-- 580661806
 ref_1.ttt)
            inner join students3 as ref_3
            on (ref_1.ttt is NULL)
        where ref_3.xxxxxxxx %
-- 378115096
 ref_3.ttt) as subq_0
  where (case when null XOR
-- 1725888562
 null then null else null end
         =
-- 604069470
 case when subq_0.c3 is not NULL then subq_0.c1 else subq_0.c1 end
        ) 
    and (case when mod
-- 1919124991
(
            null,
            (select xxxxxxxx from students3)
              ) &&
-- 1360357987
 (select xxxxxxxx from students3)
             then case when (select xxxxxxxx from students3)
               &
-- 589714786
 null then (select ttt from students3)
             else (select ttt from students3)
             end
           else case when (select xxxxxxxx from students3)
               &
-- 589714786
 null then (select ttt from students3)
             else (select ttt from students3)
             end
           end
         &
-- 1465865002
 null)), 

jennifer_1 AS (select  
    ref_5.student_id4 as c0, 
    ref_5.ttt as c1, 
    ref_5.ttt as c2, 
    ref_5.student_id4 as c3, 
    ref_5.ttt as c4, 
    case when null <
-- 2029489547
 ref_5.xxxxxxxx then (select student_id4 from students3)
         else (select student_id4 from students3)
         end
       as c5, 
    case when ref_5.student_id4 &
-- 73043227
 case when (ref_5.ttt |
-- 2081813252
 ref_5.xxxxxxxx) 
            or (ref_5.xxxxxxxx >
-- 1132033398
 ref_5.student_id4) then ref_5.xxxxxxxx else ref_5.xxxxxxxx end
           then 95 else 95 end
       as c6, 
    ref_5.student_id4 as c7, 
    ref_5.xxxxxxxx as c8, 
    ref_5.student_id4 as c9
  from 
    students3 as ref_5
  where ref_5.ttt <>
-- 1993184210
 ref_5.student_id4)
select  
    case when (select xxxxxxxx from students3)
           |
-- 668210423
 subq_1.c1 then subq_1.c0 else subq_1.c0 end
       as c0, 
    case when ((select student_id4 from students3)
             !=
-- 1513784061
 (select ttt from students3)
            ) 
        and (case when (select ttt from students3)
                 XOR
-- 1916988100
 2 then (select student_id4 from students3)
               else (select student_id4 from students3)
               end
             is not NULL) then subq_1.c0 else subq_1.c0 end
       as c1
  from 
    (select  
          ref_7.c15 as c0, 
          case when ref_9.c1 <
-- 2029489547
 ref_9.c8 then ref_7.c14 else ref_7.c14 end
             as c1, 
          ref_12.student_id3 as c2
        from 
          students as ref_6
                inner join jennifer_0 as ref_7
                on (ref_6.student_id2 = ref_7.c0 )
              right join jennifer_0 as ref_8
                left join jennifer_1 as ref_9
                on ((ref_9.c8 <=
-- 1929015271
 ref_9.c2) 
                    and (ref_9.c1 ||
-- 1868200108
 ref_8.c13))
              on (EXISTS (
                  select  
                      ref_8.c6 as c0, 
                      ref_6.student_id as c1
                    from 
                      students as ref_10
                    where (EXISTS (
                        select  
                            ref_6.student_id3 as c0, 
                            ref_9.c4 as c1, 
                            ref_11.student_id3 as c2, 
                            ref_7.c14 as c3, 
                            ref_7.c7 as c4, 
                            ref_10.student_id as c5
                          from 
                            students as ref_11
                          where (ref_9.c2 MOD
-- 1033857018
 ref_9.c8) 
                            or (ref_11.student_id /
-- 1640002429
 ref_7.c2))) 
                      and ((select ttt from students3)
                           is not NULL)))
            inner join students as ref_12
            on (ref_9.c3 &
-- 388876831
 ref_8.c3)
        where ((select student_id4 from students3)
               XOR
-- 22438616
 (select xxxxxxxx from students3)
              ) 
          or ((ref_9.c1 OR
-- 105152916
 ref_7.c9) 
            or (ref_6.student_id3 is not NULL))) as subq_1
  where case when EXISTS (
        select  
            subq_1.c1 as c0
          from 
            jennifer_1 as ref_13
              inner join jennifer_1 as ref_14
              on (ref_13.c3 <>
-- 797005272
 null)
          where (1<>1)) then VALUES
-- 1947356959
(
        subq_1.c1) else VALUES
-- 1947356959
(
        subq_1.c1) end
       ^
-- 350285732
 subq_1.c0
