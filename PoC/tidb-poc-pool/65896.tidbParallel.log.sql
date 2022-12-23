WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c2 as c1, 
    (select xxxxxxxx from students3)
       as c2, 
    case when (select xxxxxxxx from students3)
           MOD
-- 1537387453
 QUARTER
-- 1523381652
(
          subq_0.c0) then case when (((select xxxxxxxx from students3)
                 <
-- 157840563
 subq_0.c3) 
            and (((select student_id4 from students3)
                   !=
-- 829056151
 (select xxxxxxxx from students3)
                  ) 
              or (subq_0.c2 LIKE
-- 2126925575
 subq_0.c4))) 
          or (subq_0.c4 is NULL) then subq_0.c1 else subq_0.c1 end
         else case when (((select xxxxxxxx from students3)
                 <
-- 157840563
 subq_0.c3) 
            and (((select student_id4 from students3)
                   !=
-- 829056151
 (select xxxxxxxx from students3)
                  ) 
              or (subq_0.c2 LIKE
-- 2126925575
 subq_0.c4))) 
          or (subq_0.c4 is NULL) then subq_0.c1 else subq_0.c1 end
         end
       as c3, 
    subq_0.c5 as c4, 
    subq_0.c0 as c5
  from 
    (select  
          ref_3.ttt as c0, 
          ref_5.student_id4 as c1, 
          ref_3.student_id4 as c2, 
          ref_6.student_id4 as c3, 
          85 as c4, 
          ref_3.student_id4 as c5
        from 
          students as ref_0
              left join students3 as ref_1
                left join students3 as ref_2
                  right join students3 as ref_3
                  on (ref_2.student_id4 = ref_3.student_id4 )
                on (EXISTS (
                    select  
                        ref_4.student_id3 as c0
                      from 
                        students as ref_4
                      where (1<>1)))
              on (((ref_3.student_id4 XOR
-- 78432299
 ref_2.xxxxxxxx) 
                    or (ref_3.xxxxxxxx XOR
-- 1187070491
 ref_1.ttt)) 
                  or (ref_2.ttt OR
-- 1223650303
 ref_3.xxxxxxxx))
            left join students3 as ref_5
              right join students3 as ref_6
              on (ref_6.xxxxxxxx >
-- 605419535
 ref_6.student_id4)
            on ((EXISTS (
                  select  
                      ref_2.ttt as c0, 
                      19 as c1
                    from 
                      students3 as ref_7
                    where (1=1))) 
                and (ref_6.ttt &&
-- 2112528260
 69))
        where ref_0.student_id3 =
-- 1348601478
 ref_6.ttt) as subq_0
  where subq_0.c4 |
-- 867266229
 nullif(coalesce(log
-- 2014847299
(
          subq_0.c5),
        LOG
-- 2009900574
(
          subq_0.c0,
          subq_0.c5)),
      UUID_TO_BIN
-- 546299808
(
        (select xxxxxxxx from students3)
          ,
        subq_0.c0))), 

jennifer_1 AS (select  
    10 as c0, 
    case when (1=1) then subq_1.c2 else subq_1.c2 end
       as c1, 
    subq_1.c2 as c2, 
    subq_1.c3 as c3, 
    coalesce(subq_1.c2,
      subq_1.c0) as c4
  from 
    (select  
          ref_8.student_id2 as c0, 
          ref_8.student_id2 as c1, 
          ref_8.student_id3 as c2, 
          ref_8.student_id3 as c3
        from 
          students as ref_8
            right join students as ref_9
            on ((ref_9.student_id LIKE
-- 2126925575
 ref_8.student_id2) 
                or (null !=
-- 299872531
 ref_9.student_id3))
        where ref_8.student_id2 OR
-- 1653754212
 (select ttt from students3)
            ) as subq_1
  where (case when coalesce((select xxxxxxxx from students3)
              ,
            null) XOR
-- 716256340
 subq_1.c1 then case when EXISTS (
            select  
                (select ttt from students3)
                   as c0, 
                subq_1.c1 as c1, 
                ref_10.student_id as c2, 
                subq_1.c0 as c3, 
                subq_1.c0 as c4, 
                ref_10.student_id2 as c5, 
                subq_1.c1 as c6, 
                subq_1.c0 as c7, 
                ref_10.student_id2 as c8, 
                ref_10.student_id as c9, 
                ref_10.student_id2 as c10, 
                ref_10.student_id as c11, 
                subq_1.c1 as c12, 
                ref_10.student_id2 as c13, 
                ref_10.student_id as c14, 
                subq_1.c3 as c15, 
                subq_1.c2 as c16
              from 
                students as ref_10
              where null OR
-- 998256876
 null) then (select ttt from students3)
             else (select ttt from students3)
             end
           else case when EXISTS (
            select  
                (select ttt from students3)
                   as c0, 
                subq_1.c1 as c1, 
                ref_10.student_id as c2, 
                subq_1.c0 as c3, 
                subq_1.c0 as c4, 
                ref_10.student_id2 as c5, 
                subq_1.c1 as c6, 
                subq_1.c0 as c7, 
                ref_10.student_id2 as c8, 
                ref_10.student_id as c9, 
                ref_10.student_id2 as c10, 
                ref_10.student_id as c11, 
                subq_1.c1 as c12, 
                ref_10.student_id2 as c13, 
                ref_10.student_id as c14, 
                subq_1.c3 as c15, 
                subq_1.c2 as c16
              from 
                students as ref_10
              where null OR
-- 998256876
 null) then (select ttt from students3)
             else (select ttt from students3)
             end
           end
         ||
-- 1755471652
 subq_1.c1) 
    or ((EXISTS (
        select  
            ref_11.student_id4 as c0, 
            ref_11.ttt as c1, 
            ref_11.ttt as c2, 
            98 as c3, 
            (select xxxxxxxx from students3)
               as c4, 
            subq_1.c2 as c5, 
            ref_11.ttt as c6, 
            subq_1.c3 as c7, 
            ref_11.xxxxxxxx as c8, 
            ref_11.xxxxxxxx as c9, 
            (select student_id4 from students3)
               as c10
          from 
            students3 as ref_11
          where ref_11.ttt LIKE
-- 842217685
 ref_11.ttt)) 
      or ((select xxxxxxxx from students3)
           ^
-- 169916240
 case when subq_1.c2 AND
-- 1065261921
 (select ttt from students3)
               then case when null XOR
-- 1187070491
 (select ttt from students3)
                 then (select ttt from students3)
               else (select ttt from students3)
               end
             else case when null XOR
-- 1187070491
 (select ttt from students3)
                 then (select ttt from students3)
               else (select ttt from students3)
               end
             end
          )))
select  
    ref_12.c2 as c0
  from 
    jennifer_0 as ref_12
  where (ref_12.c2 *
-- 637945550
 ref_12.c2) 
    or (VALUES
-- 323791664
(
        ref_12.c3) |
-- 277944539
 ref_12.c1)
