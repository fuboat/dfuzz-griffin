WITH 
jennifer_0 AS (select  
    ref_0.student_id4 as c0, 
    coalesce((select student_id from students)
        ,
      subq_0.c3) as c1, 
    subq_0.c3 as c2, 
    ref_0.student_id4 as c3, 
    subq_0.c1 as c4, 
    ref_0.student_id4 as c5, 
    ref_0.xxxxxxxx as c6, 
    ref_0.ttt as c7, 
    (select student_id2 from students)
       as c8, 
    ref_0.ttt as c9, 
    ref_0.ttt as c10, 
    subq_0.c4 as c11, 
    36 as c12, 
    subq_0.c2 as c13, 
    5 as c14, 
    subq_0.c2 as c15, 
    subq_0.c1 as c16, 
    ref_0.xxxxxxxx as c17, 
    (select student_id from students)
       as c18, 
    subq_0.c0 as c19, 
    ref_0.ttt as c20, 
    ref_0.student_id4 as c21, 
    subq_0.c4 as c22, 
    subq_0.c2 as c23, 
    (select student_id4 from students3)
       as c24, 
    ref_0.student_id4 as c25, 
    case when ref_0.xxxxxxxx MOD
-- 1357277495
 subq_0.c1 then nullif(subq_0.c4,
        subq_0.c5) else nullif(subq_0.c4,
        subq_0.c5) end
       as c26
  from 
    students3 as ref_0
      left join (select  
            ref_1.student_id3 as c0, 
            ref_1.student_id2 as c1, 
            ref_1.student_id as c2, 
            ref_1.student_id as c3, 
            ref_1.student_id as c4, 
            ref_1.student_id as c5, 
            ref_1.student_id3 as c6
          from 
            students as ref_1
          where EXISTS (
            select  
                ref_1.student_id as c0, 
                ref_1.student_id as c1, 
                ref_2.ttt as c2, 
                (select student_id2 from students)
                   as c3, 
                ref_2.student_id4 as c4, 
                ref_1.student_id3 as c5, 
                ref_1.student_id as c6, 
                ref_2.ttt as c7, 
                ref_1.student_id3 as c8, 
                ref_1.student_id3 as c9, 
                ref_1.student_id as c10, 
                ref_1.student_id as c11, 
                ref_2.ttt as c12, 
                ref_1.student_id2 as c13, 
                ref_2.ttt as c14, 
                ref_1.student_id3 as c15, 
                ref_2.student_id4 as c16, 
                ref_1.student_id as c17, 
                ref_1.student_id3 as c18, 
                ref_2.student_id4 as c19, 
                ref_1.student_id as c20
              from 
                students3 as ref_2
              where ref_2.student_id4 !=
-- 643434610
 ref_2.ttt)) as subq_0
      on (ref_0.student_id4 = subq_0.c0 )
  where case when (subq_0.c5 <
-- 1358210462
 ref_0.xxxxxxxx) 
        and ((1=1)) then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
       ||
-- 463848755
 ref_0.xxxxxxxx), 

jennifer_1 AS (select  
    subq_2.c0 as c0, 
    subq_2.c0 as c1, 
    case when (1=1) then subq_1.c1 else subq_1.c1 end
       as c2, 
    (select student_id from students)
       as c3, 
    case when subq_2.c0 <
-- 1540452947
 subq_1.c10 then subq_1.c3 else subq_1.c3 end
       as c4, 
    subq_1.c3 as c5, 
    subq_2.c0 as c6, 
    subq_2.c0 as c7, 
    subq_2.c0 as c8, 
    case when EXISTS (
        select  
            ref_9.student_id3 as c0, 
            subq_1.c7 as c1, 
            ref_9.student_id2 as c2
          from 
            students3 as ref_8
              right join students as ref_9
              on (ref_8.ttt !=
-- 1565893966
 subq_1.c7)
          where (1<>1)) then (select student_id2 from students)
         else (select student_id2 from students)
         end
       as c9, 
    case when subq_1.c5 XOR
-- 1179695789
 (select ttt from students3)
           then subq_2.c0 else subq_2.c0 end
       as c10
  from 
    (select  
            ref_3.student_id2 as c0, 
            (select student_id4 from students3)
               as c1, 
            ref_3.student_id as c2, 
            ref_3.student_id2 as c3, 
            ref_3.student_id2 as c4, 
            ref_3.student_id as c5, 
            ref_3.student_id3 as c6, 
            ref_3.student_id2 as c7, 
            ref_3.student_id3 as c8, 
            ref_3.student_id2 as c9, 
            ref_3.student_id3 as c10, 
            ref_3.student_id as c11
          from 
            students as ref_3
          where null !=
-- 223519192
 null) as subq_1
      right join (select  
            ref_4.xxxxxxxx as c0
          from 
            students3 as ref_4
          where EXISTS (
            select  
                ref_4.xxxxxxxx as c0, 
                ref_4.student_id4 as c1
              from 
                students as ref_5
                  left join students3 as ref_6
                  on ((1=1))
              where (ref_4.ttt is NULL) 
                and (EXISTS (
                  select  
                      ref_7.student_id2 as c0, 
                      ref_4.ttt as c1, 
                      (select student_id from students)
                         as c2, 
                      ref_5.student_id as c3, 
                      ref_5.student_id2 as c4, 
                      ref_6.ttt as c5, 
                      ref_4.ttt as c6, 
                      ref_4.xxxxxxxx as c7, 
                      ref_7.student_id3 as c8, 
                      ref_7.student_id3 as c9, 
                      ref_4.xxxxxxxx as c10, 
                      ref_7.student_id as c11, 
                      ref_5.student_id2 as c12, 
                      ref_6.ttt as c13
                    from 
                      students as ref_7
                    where (ref_4.xxxxxxxx >=
-- 125249653
 50) 
                      or (ref_4.xxxxxxxx MOD
-- 1872690216
 ref_6.ttt))))) as subq_2
      on ((select ttt from students3)
             %
-- 788193961
 subq_1.c7)
  where case when subq_1.c1 is not NULL then nullif(case when ((subq_2.c0 <
-- 221715416
 null) 
              and (subq_2.c0 is not NULL)) 
            or (subq_1.c6 is NULL) then (select ttt from students3)
             else (select ttt from students3)
             end
          ,
        VALUES
-- 756425528
(
          subq_1.c9)) else nullif(case when ((subq_2.c0 <
-- 221715416
 null) 
              and (subq_2.c0 is not NULL)) 
            or (subq_1.c6 is NULL) then (select ttt from students3)
             else (select ttt from students3)
             end
          ,
        VALUES
-- 756425528
(
          subq_1.c9)) end
       %
-- 788193961
 subq_1.c5), 

jennifer_2 AS (select  
    case when (subq_3.c2 is not NULL) 
        or (((subq_3.c1 <>
-- 132752878
 null) 
            and (subq_3.c2 &
-- 1579475393
 subq_3.c2)) 
          and ((null <
-- 523169411
 (select ttt from students3)
                ) 
            or (null <=
-- 266658472
 (select ttt from students3)
                ))) then subq_3.c6 else subq_3.c6 end
       as c0
  from 
    (select  
          ref_11.student_id3 as c0, 
          ref_11.student_id as c1, 
          ref_10.xxxxxxxx as c2, 
          ref_10.student_id4 as c3, 
          ref_11.student_id2 as c4, 
          ref_11.student_id as c5, 
          ref_12.student_id as c6, 
          ref_10.student_id4 as c7, 
          ref_10.student_id4 as c8
        from 
          students3 as ref_10
              left join students as ref_11
              on ((ref_10.xxxxxxxx ^
-- 1904521677
 ref_11.student_id3) 
                  and (ref_11.student_id !=
-- 934215677
 ref_10.xxxxxxxx))
            right join students as ref_12
            on (ref_11.student_id3 %
-- 1633066900
 ref_12.student_id)
        where ((1<>1)) 
          or (((1=1)) 
            or ((ref_10.xxxxxxxx /
-- 1944209701
 ref_11.student_id) 
              and (ref_11.student_id3 OR
-- 98121633
 ref_12.student_id3)))) as subq_3
  where (select ttt from students3)
       %
-- 788193961
 case when case when subq_3.c2 !=
-- 553363473
 subq_3.c6 then subq_3.c5 else subq_3.c5 end
           is not NULL then subq_3.c4 else subq_3.c4 end
      ), 

jennifer_3 AS (select  
    ref_13.student_id2 as c0, 
    ref_15.student_id2 as c1, 
    (select student_id from students)
       as c2, 
    ref_15.student_id as c3, 
    case when ref_15.student_id2 |
-- 491083941
 null then case when ((select ttt from students3)
               >
-- 953872115
 (select ttt from students3)
              ) 
          or ((select xxxxxxxx from students3)
               >
-- 179264119
 null) then ref_13.student_id3 else ref_13.student_id3 end
         else case when ((select ttt from students3)
               >
-- 953872115
 (select ttt from students3)
              ) 
          or ((select xxxxxxxx from students3)
               >
-- 179264119
 null) then ref_13.student_id3 else ref_13.student_id3 end
         end
       as c4, 
    case when EXISTS (
        select  
            ref_16.student_id4 as c0, 
            (select student_id2 from students)
               as c1, 
            ref_13.student_id3 as c2, 
            ref_14.student_id3 as c3, 
            (select xxxxxxxx from students3)
               as c4
          from 
            students3 as ref_16
          where ref_14.student_id3 OR
-- 1936057684
 ref_16.xxxxxxxx) then ref_13.student_id2 else ref_13.student_id2 end
       as c5, 
    ref_13.student_id3 as c6, 
    ref_13.student_id as c7, 
    ref_14.student_id2 as c8, 
    (select student_id2 from students)
       as c9, 
    (select student_id2 from students)
       as c10, 
    ref_13.student_id as c11, 
    ref_14.student_id as c12, 
    9 as c13, 
    case when EXISTS (
        select  
            ref_18.xxxxxxxx as c0, 
            ref_14.student_id2 as c1, 
            ref_15.student_id3 as c2, 
            (select student_id4 from students3)
               as c3, 
            ref_18.student_id4 as c4, 
            ref_14.student_id3 as c5, 
            ref_18.ttt as c6, 
            ref_14.student_id as c7, 
            ref_17.student_id4 as c8
          from 
            students3 as ref_17
              left join students3 as ref_18
              on (ref_18.xxxxxxxx <=
-- 49922390
 ref_15.student_id2)
          where ref_17.xxxxxxxx &&
-- 1032386703
 ref_17.xxxxxxxx) then ref_14.student_id2 else ref_14.student_id2 end
       as c14, 
    ref_13.student_id3 as c15, 
    ref_14.student_id as c16, 
    ref_14.student_id3 as c17, 
    (select student_id4 from students3)
       as c18, 
    62 as c19, 
    nullif(ref_15.student_id2,
      ref_13.student_id) as c20
  from 
    students as ref_13
      inner join students as ref_14
        left join students as ref_15
        on ((select ttt from students3)
               >
-- 1228986977
 ref_14.student_id3)
      on ((1<>1))
  where EXISTS (
    select  
        ref_15.student_id3 as c0
      from 
        (select  
              ref_15.student_id as c0
            from 
              students as ref_19
            where null MOD
-- 1543673258
 (select ttt from students3)
                ) as subq_4
      where COALESCE
-- 2014235614
(
          83,
          (select xxxxxxxx from students3)
            ) !=
-- 223519192
 case when (1<>1) then null else null end
          ))
select  
    ref_24.c7 as c0
  from 
    students as ref_20
          right join jennifer_2 as ref_21
            left join jennifer_1 as ref_22
            on (ref_21.c0 is not NULL)
          on ((select student_id from students)
                 is NULL)
        right join jennifer_3 as ref_23
          left join jennifer_1 as ref_24
          on (ref_24.c0 &
-- 1227025100
 null)
        on (ref_23.c15 &
-- 1208736065
 ref_22.c6)
      right join (select  
            ref_26.c15 as c0, 
            ref_26.c20 as c1, 
            ref_26.c3 as c2, 
            ref_25.student_id3 as c3, 
            24 as c4, 
            ref_25.student_id3 as c5
          from 
            students as ref_25
              right join jennifer_0 as ref_26
              on (ref_26.c6 OR
-- 420253647
 ref_26.c16)
          where (1=1)) as subq_5
      on (((subq_5.c1 >
-- 587044853
 null) 
            or (subq_5.c1 %
-- 249499286
 ref_22.c7)) 
          and (subq_5.c4 >=
-- 165669314
 ref_22.c10))
  where subq_5.c1 LIKE
-- 1259064611
 ref_23.c15
