WITH 
jennifer_0 AS (select  
    ref_0.student_id as c0, 
    ref_0.student_id3 as c1, 
    ref_0.student_id2 as c2, 
    ref_0.student_id3 as c3, 
    ref_0.student_id3 as c4, 
    ref_0.student_id as c5, 
    ref_0.student_id3 as c6, 
    ref_0.student_id as c7, 
    ref_0.student_id3 as c8, 
    ref_0.student_id2 as c9, 
    nullif(ref_0.student_id2,
      ref_0.student_id2) as c10, 
    ref_0.student_id2 as c11, 
    ref_0.student_id2 as c12
  from 
    students as ref_0
  where ((select xxxxxxxx from students3)
         <
-- 1450573622
 null) 
    and (null LIKE
-- 1503885238
 ref_0.student_id2)), 

jennifer_1 AS (select  
    subq_0.c4 as c0, 
    subq_0.c5 as c1, 
    subq_0.c2 as c2, 
    subq_0.c2 as c3, 
    51 as c4, 
    subq_0.c5 as c5, 
    subq_0.c1 as c6, 
    subq_0.c2 as c7, 
    subq_0.c2 as c8, 
    subq_0.c3 as c9, 
    subq_0.c1 as c10, 
    case when 97 is not NULL then JSON_KEYS
-- 1213735047
(
        subq_0.c1,
        subq_0.c3) else JSON_KEYS
-- 1213735047
(
        subq_0.c1,
        subq_0.c3) end
       as c11, 
    subq_0.c2 as c12, 
    subq_0.c2 as c13, 
    subq_0.c1 as c14, 
    case when (1<>1) then subq_0.c4 else subq_0.c4 end
       as c15, 
    subq_0.c2 as c16, 
    (select ttt from students3)
       as c17
  from 
    (select  
          (select xxxxxxxx from students3)
             as c0, 
          ref_1.ttt as c1, 
          ref_1.xxxxxxxx as c2, 
          ref_1.xxxxxxxx as c3, 
          ref_1.ttt as c4, 
          ref_1.xxxxxxxx as c5, 
          ref_1.student_id4 as c6
        from 
          students3 as ref_1
        where null AND
-- 430253414
 null) as subq_0
  where subq_0.c4 XOR
-- 887077888
 subq_0.c1), 

jennifer_2 AS (select  
    ref_2.student_id as c0, 
    (select student_id from students)
       as c1
  from 
    students as ref_2
  where case when ref_2.student_id3 is NULL then JSON_MERGE_PATCH
-- 1934657902
(
        (select ttt from students3)
          ,
        (select ttt from students3)
          ) else JSON_MERGE_PATCH
-- 1934657902
(
        (select ttt from students3)
          ,
        (select ttt from students3)
          ) end
       *
-- 1622597488
 REPEAT
-- 2117923969
(
      ref_2.student_id2,
      (select xxxxxxxx from students3)
        )), 

jennifer_3 AS (select  
    subq_1.c0 as c0, 
    subq_1.c1 as c1
  from 
    (select  
          ref_6.student_id4 as c0, 
          ref_5.student_id4 as c1
        from 
          students3 as ref_3
                inner join students3 as ref_4
                  left join students3 as ref_5
                  on ((1<>1))
                on (ref_4.student_id4 |
-- 1605539862
 ref_4.student_id4)
              right join students3 as ref_6
                inner join students3 as ref_7
                on (ref_7.xxxxxxxx &
-- 1264095060
 ref_6.ttt)
              on (ref_4.student_id4 = ref_7.student_id4 )
            inner join students3 as ref_8
            on (ref_3.student_id4 =
-- 1070575321
 ref_7.ttt)
        where ref_4.ttt %
-- 1914544919
 ref_8.xxxxxxxx) as subq_1
  where ORD
-- 218574358
(
      null) <=
-- 1884167637
 UNIX_TIMESTAMP
-- 2135962564
(
      subq_1.c1)), 

jennifer_4 AS (select  
    ref_9.student_id2 as c0, 
    22 as c1, 
    ref_9.student_id3 as c2, 
    case when EXISTS (
        select  
            ref_10.xxxxxxxx as c0, 
            ref_10.ttt as c1, 
            ref_9.student_id3 as c2, 
            ref_9.student_id3 as c3, 
            ref_10.xxxxxxxx as c4, 
            ref_11.student_id4 as c5, 
            (select student_id2 from students)
               as c6, 
            ref_11.student_id4 as c7, 
            ref_11.student_id4 as c8, 
            ref_11.ttt as c9, 
            ref_10.xxxxxxxx as c10, 
            ref_11.xxxxxxxx as c11
          from 
            students3 as ref_10
              inner join students3 as ref_11
              on ((1=1))
          where (((1=1)) 
              and (ref_10.xxxxxxxx >=
-- 1309383303
 ref_9.student_id3)) 
            and (ref_10.xxxxxxxx &
-- 1956297539
 ref_10.xxxxxxxx)) then ref_9.student_id2 else ref_9.student_id2 end
       as c3
  from 
    students as ref_9
  where ref_9.student_id3 OR
-- 318561886
 (select xxxxxxxx from students3)
      )
select  
    ref_12.c2 as c0, 
    case when ref_14.c9 XOR
-- 478034945
 33 then ref_13.c5 else ref_13.c5 end
       as c1, 
    ref_14.c7 as c2, 
    ref_13.c15 as c3, 
    nullif(case when (ref_14.c4 !=
-- 1967513926
 ref_14.c10) 
          or ((((ref_14.c7 is not NULL) 
                or ((ref_13.c12 &&
-- 2007905771
 ref_13.c15) 
                  and ((ref_13.c17 %
-- 1914544919
 ref_13.c1) 
                    or ((1<>1))))) 
              and (ref_12.c7 AND
-- 552910253
 ref_13.c6)) 
            or ((1=1))) then ref_14.c1 else ref_14.c1 end
        ,
      case when 61 MOD
-- 1450956042
 ref_13.c14 then ref_14.c8 else ref_14.c8 end
        ) as c4, 
    ref_14.c8 as c5, 
    ref_12.c11 as c6, 
    ref_12.c5 as c7, 
    nullif(ref_12.c2,
      ref_14.c2) as c8, 
    case when (ref_13.c3 |
-- 1985433483
 ref_13.c17) 
        or (ref_13.c12 ||
-- 1388803074
 ref_13.c13) then (select student_id from students)
         else (select student_id from students)
         end
       as c9, 
    ref_14.c12 as c10, 
    ref_12.c0 as c11, 
    ref_12.c0 as c12, 
    ref_13.c5 as c13, 
    ref_12.c2 as c14
  from 
    jennifer_0 as ref_12
      left join jennifer_1 as ref_13
        inner join jennifer_0 as ref_14
        on (((select student_id4 from students3)
                 &&
-- 270744729
 ref_13.c1) 
            and (ref_13.c9 is not NULL))
      on (ref_12.c5 = ref_13.c4 )
  where ref_14.c1 >=
-- 1486222842
 case when (ref_12.c2 is NULL) 
        or (((1=1)) 
          or ((ref_13.c13 <
-- 1450573622
 ref_13.c9) 
            and (ref_12.c12 <>
-- 1501252996
 (select ttt from students3)
                ))) then VALUES
-- 336428585
(
        ref_13.c12) else VALUES
-- 336428585
(
        ref_13.c12) end
      
